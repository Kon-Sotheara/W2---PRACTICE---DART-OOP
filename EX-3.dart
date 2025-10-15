class MyDuration {
  final double _milliseconds;

  MyDuration (this._milliseconds) 
    : assert(_milliseconds >= 0, 'Duration should not be negative!');

  MyDuration.fromHours(double hours) 
    : _milliseconds = hours * 60 * 60 * 1000 ,
      assert(hours >= 0, 'Hours should not be negative!');
  
  MyDuration.fromMinutes(double minutes) 
    : _milliseconds = minutes * 60 * 1000 ,
      assert(minutes >= 0, 'Minutes should not be negative!');

  MyDuration.fromSeconds(double seconds) 
    : _milliseconds = seconds * 1000,
      assert(seconds >= 0, 'Seconds should not be negative!');

  // overloading operator
  MyDuration operator+(MyDuration other) {
    return MyDuration(_milliseconds + other._milliseconds);
  } 

  MyDuration operator-(MyDuration other) {
    var result = _milliseconds - other._milliseconds;
    if (result < 0) {
      throw Exception('Result duration cannot be negative!');
    } else {
      return MyDuration(result);
    }
  }

  bool operator>(MyDuration other) {
    return _milliseconds > other._milliseconds;
  }

    // Display the duration in a readable format
    @override
    String toString() {
      int seconds = (_milliseconds / 1000).round();
      int minutes = (seconds / 60).floor();
      seconds = seconds % 60;
      int hours = (minutes / 60).floor();
      minutes = minutes % 60;
      return '$hours hours, $minutes minutes, $seconds seconds';
    }
}
void main() {
  MyDuration duration1 = MyDuration.fromHours(3); // 3 hours
  MyDuration duration2 = MyDuration.fromMinutes(45); // 45 minutes
  print(duration1 + duration2); // 3 hours, 45 minutes, 0 seconds
  print(duration1>duration2); //true

  try {
    print(duration2 - duration1); // This will throw an exception
  } catch (e) {
    print(e); 
  }
}