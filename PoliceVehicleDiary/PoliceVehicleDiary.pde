// Dear Data 100 — A Diary of Police Vehicle Sightings
// Based on 61 real daily observations from 10 October to 9 December 2026.
// Each dot represents one police vehicle seen on that day.
// Blue = sirens and/or blue lights activated; grey = not activated.
// No mouse or keyboard interaction is required.

Table observations;
PFont diaryFont;

void setup() {
  size(1400, 850);
  smooth();
  diaryFont = createFont("SansSerif", 16);
  textFont(diaryFont);

  // The CSV must be inside the sketch's data folder.
  observations = loadTable("police_vehicles_observations.csv", "header");
  if (observations == null) {
    println("ERROR: CSV file missing from the data folder.");
    exit();
    return;
  }

  println("Days recorded: " + observations.getRowCount());
  println("Total police vehicles: " + sumColumn("vehicles_seen"));
  println("Sirens/lights active: " + sumColumn("emergency_active"));
  noLoop(); // A static diary; redraw once when the program starts.
}

void draw() {
  background(18, 30, 47);
  textAlign(LEFT);
  fill(246, 249, 252);
  textSize(34);
  text("A DIARY OF POLICE VEHICLE SIGHTINGS", 65, 73);
  textSize(18);
  fill(172, 195, 217);
  text("10 October - 9 December 2026  |  One dot = one vehicle", 65, 110);

  // Legend and automatically calculated statistics.
  fill(42, 166, 255);
  circle(75, 155, 14);
  fill(215, 228, 240);
  textSize(15);
  text("Sirens and/or blue lights on", 93, 161);
  fill(146, 164, 184);
  circle(357, 155, 14);
  fill(215, 228, 240);
  text("No emergency signals observed", 375, 161);

  int days = observations.getRowCount();
  int vehiclesTotal = sumColumn("vehicles_seen");
  int emergencyTotal = sumColumn("emergency_active");
  float share = vehiclesTotal == 0 ? 0 : 100.0 * emergencyTotal / vehiclesTotal;
  textSize(17);
  fill(248);
  text(days + " days", 740, 160);
  text(vehiclesTotal + " vehicles", 850, 160);
  text(emergencyTotal + " emergency active", 1005, 160);
  text(nf(share, 0, 1) + "%", 1290, 160);

  // Two lines of up to 31 days keep the full 61-day diary readable.
  int columnsPerRow = 31;
  float gap = (width - 130.0) / columnsPerRow;
  float[] baselines = {395, 743};

  // Day groups are labelled separately so October-December is legible.
  textSize(15);
  fill(169, 193, 215);
  text("DAYS 01–31  •  10 OCT – 09 NOV", 65, 191);
  text("DAYS 32–61  •  10 NOV – 09 DEC", 65, 495);

  stroke(62, 81, 102);
  line(60, baselines[0] + 17, width - 50, baselines[0] + 17);
  line(60, baselines[1] + 17, width - 50, baselines[1] + 17);
  noStroke();

  for (int i = 0; i < days; i++) {
    TableRow entry = observations.getRow(i);
    int count = entry.getInt("vehicles_seen");
    int emergency = entry.getInt("emergency_active");
    String isoDate = entry.getString("date");
    String shortDate = isoDate.substring(8, 10) + "/" + isoDate.substring(5, 7);

    int row = i / columnsPerRow;
    int col = i % columnsPerRow;
    if (row >= baselines.length) break;

    float x = 65 + gap * (col + 0.5);
    float baseline = baselines[row];

    // Draw a stack of dots: blue first, then grey.
    for (int dot = 0; dot < count; dot++) {
      if (dot < emergency) fill(42, 166, 255);
      else fill(146, 164, 184);
      circle(x, baseline - dot * 11, 12);
    }

    textAlign(CENTER);
    textSize(11);
    fill(225, 235, 244);
    text(shortDate, x, baseline + 33);
    textSize(14);
    text(count, x, baseline + 55);
  }
  textAlign(LEFT);
  fill(166, 186, 205);
  textSize(14);
  text("Personal sightings recorded daily; these are observations, not official police statistics.", 65, 836);

  // Save the FULL 1400 x 850 canvas, including the part hidden by the taskbar.
  // setup() uses noLoop(), so this runs only once per launch.
  saveFrame("DearData_Final_Visualisation.png");
  println("Saved full visualisation: DearData_Final_Visualisation.png");
}

// A METHOD THAT RETURNS A VALUE:
// It takes the name of a CSV column and adds up its numbers.
int sumColumn(String columnName) {
  int sum = 0;
  for (int i = 0; i < observations.getRowCount(); i++) {
    sum += observations.getRow(i).getInt(columnName);
  }
  return sum;
}
