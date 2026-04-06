class LocalDB {

  static List<Map<String, dynamic>> leaveRequests = [
    {
      "id": "1",
      "name": "Rahul",
      "room": "A-101",
      "reason": "Going home",
      "fromDate": "10 Feb",
      "toDate": "15 Feb",
      "status": "pending",

      // 🆕 NEW FIELDS
      "parentContact": "9876543210",
      "parentInformed": true,
    }
  ];
}