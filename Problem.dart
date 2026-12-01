

class Problem {
  int _number;
  String _language;
  int _grade;

  //Constructor
  Problem(this._number, this._language, this._grade);

  //Setter Getter
  void setNumber(number) {
    _number = number;
  }

  void setLanguage(language) {
    _language = language;
  }

  void setGrade(grade) {
    _grade = grade;
  }

  int getNumber() => _number;

  String getLanguage() => _language;

  int getGrade() => _grade;
}
