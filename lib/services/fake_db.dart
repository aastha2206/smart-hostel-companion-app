class FakeDB {

  // 🔴 SOS DATA
  static List<Map<String, dynamic>> sos = [
    {
      "id": "1",
      "name": "Rahul",
      "room": "A-101",
      "status": "active"
    },
    {
      "id": "2",
      "name": "Aman",
      "room": "B-202",
      "status": "resolved"
    },
  ];

  // 🟡 LEAVE REQUESTS
  static List<Map<String, dynamic>> leaves = [
    {
      "id": "1",
      "name": "Priya",
      "reason": "Home Visit",
      "status": "pending"
    },
    {
      "id": "2",
      "name": "Neha",
      "reason": "Medical",
      "status": "approved"
    },
  ];

  // 🔵 COMPLAINTS
  static List<Map<String, dynamic>> complaints = [
    {
      "id": "1",
      "title": "Fan not working",
      "room": "A-102",
      "status": "open"
    },
    {
      "id": "2",
      "title": "Water leakage",
      "room": "B-201",
      "status": "resolved"
    },
  ];
  static List<Map<String, dynamic>> doctorSchedules = [
  {
    "id": "1",
    "doctor": "Dr. Mehta",
    "date": "10 Oct",
    "time": "5 PM"
  }
];
}