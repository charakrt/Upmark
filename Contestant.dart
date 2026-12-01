import 'Problem.dart';

class Contestant {
  int _code;
  String _name;
  String _lastName;
  List<Problem> _problems;
  int _totalGrade;

  //Constructor
  Contestant(this._name, this._lastName, this._code, this._problems)
    : _totalGrade = 0;

  //Setter Getter
  void setCode(code) {
    _code = code;
  }

  void setName(name) {
    _name = name;
  }

  void setLastName(lastName) {
    _lastName = lastName;
  }

  void setProblems(problems) {
    _problems = problems;
  }

  void setTotalGrade(grade) {
    _totalGrade = grade;
  }

  int getCode() => _code;

  String getName() => _name;

  String getLastName() => _lastName;

  List<Problem> getProblems() => _problems;

  int getTotalGrade() => _totalGrade;

  //Methods

  void printCodeNameForAContestant() {
    print(
      '\nContestant\'s code: $_code \nFirst Name: $_name \nLast Name: $_lastName ',
    );
  }

  void printSubjectsGrades() {
    int i = 0;

    for (var problem in _problems) {
      print(
        'Subject No${++i}: ${problem.getLanguage()} \nScore: ${problem.getGrade()}',
      );
    }
  }

  void printTotalGrade() {
    print('Total Score: $_totalGrade');
  }

  void calculateTotalGrade(List<Contestant> contestants) {
    for (var contestant in contestants) {
      int sum = 0;
      for (var problem in contestant._problems) {
        sum += problem.getGrade();
      }
      contestant._totalGrade = sum;
    }
  }

  void printNameAndTotalGrade(List<Contestant> contestants) {
    int position = 0;
    for (int i = 0; i < contestants.length; i++) {
      //same total score = same position
      if (i == 0 ||
          contestants[i]._totalGrade != contestants[i - 1]._totalGrade) {
        position = i + 1;
      }
      print(
        '$position. Contestant: ${contestants[i]._name} ${contestants[i]._lastName} \nTotal Score: ${contestants[i]._totalGrade}',
      );
    }
  }

  void printNameAndGradeOnASubject(List<Contestant> contestants, int subject) {
    int position = 0;
    for (int i = 0; i < contestants.length; i++) {
      int grade = contestants[i].getProblems()[subject - 1].getGrade();
      int previousGrade = 0;
      if (i > 0) {
        previousGrade = contestants[i - 1].getProblems()[subject - 1].getGrade();
      }
      //same score = same position
      if (i == 0 || grade != previousGrade) {
        position = i + 1;
      }
      print(
        '$position. Contestant: ${contestants[i]._name} ${contestants[i]._lastName}\nSubject No: $subject \nScore: $grade',
      );
    }
  }
}
