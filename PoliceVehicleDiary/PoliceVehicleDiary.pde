// Dear Data 100 - Police Vehicle Diary
// A creative visualisation of 25 days of observations.
// Each column is one day, and each dot represents one police vehicle.
// Blue dots: sirens and/or blue lights switched on.
// Grey dots: no emergency signals observed.

Table observations;

void setup() {
  size(1400, 790);
  smooth();
  observations = loadTable("police_vehicles_observations.csv", "header");
  println("Days: " + observations.getRowCount());
  println("Total vehicles: " + sumColumn("vehicles_seen"));
  println("Emergency signals: " + sumColumn("emergency_active"));
}

void draw() {
  background(18, 30, 47);
  textFont(createFont("SansSerif", 16));
  textAlign(LEFT);
  fill(255);
  textSize(32);
  text("A DIARY OF POLICE VEHICLE SIGHTINGS", 65, 65);
  textSize(18);
  fill(171, 196, 219);
  text("One dot = one vehicle. Blue = sirens and/or blue lights on.", 65, 105);

  int days = observations.getRowCount();
  float gap = (width - 135.0) / days;
  float baseline = 625;

  stroke(66, 87, 106);
  line(60, baseline + 19, width - 45, baseline + 19);
  noStroke();

  for (int i = 0; i < days; i++) {
    TableRow row = observations.getRow(i);
    int vehicles = row.getInt("vehicles_seen");
    int emergency = row.getInt("emergency_active");
    String date = row.getString("date");
    String shortDate = date.substring(8, 10) + "/" + date.substring(5, 7);
    float x = 65 + gap * (i + 0.5);

    // Stack one dot for each police vehicle observed on that day.
    for (int dot = 0; dot < vehicles; dot++) {
      if (dot < emergency) {
        fill(42, 166, 255); // Sirens and/or blue lights activated
      } else {
        fill(146, 164, 184); // No emergency signals observed
      }
      circle(x, baseline - (dot * 25), 15);
    }

    textAlign(CENTER);
    fill(230);
    textSize(12);
    text(shortDate, x, baseline + 45);
    textSize(15);
    text(vehicles, x, baseline + 70);
  }

  textAlign(LEFT);
  fill(220);
  textSize(19);
  text("Recorded: " + days + " days", 65, 751);
  text("Vehicles: " + sumColumn("vehicles_seen"), 300, 751);
  text("Emergency active: " + sumColumn("emergency_active"), 525, 751);
}

// A method: receives a column name and RETURNS the sum of that column.
// Explain this method in the coding check-in.
int sumColumn(String columnName) {
  int sum = 0;
  for (int i = 0; i < observations.getRowCount(); i++) {
    sum = sum + observations.getRow(i).getInt(columnName);
  }
  return sum;
}
