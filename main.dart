import 'Contestant.dart';
import 'dart:math';
import 'dart:io';

import 'Problem.dart';

void main() {
  List<String> contestants = [
    "Tom Robbins",
    "John Skywalker",
    "Emma Carter",
    "Lucas Brown",
    "Sophia Wilson",
    "Daniel Anderson",
    "Olivia Martinez",
    "James Taylor",
    "Mia Thomas",
    "Benjamin Jackson",
    "Charlotte White",
    "William Harris",
    "Amelia Martin",
    "Henry Thompson",
    "Evelyn Garcia",
    "Alexander Moore",
    "Harper Clark",
    "Michael Lewis",
    "Ella Walker",
    "Ethan Hall",
    "Ava Allen",
    "Jacob Young",
    "Emily King",
    "Matthew Wright",
    "Scarlett Scott",
    "David Green",
    "Grace Adams",
    "Joseph Baker",
    "Chloe Nelson",
    "Samuel Hill",
    "Lily Campbell",
    "Andrew Mitchell",
    "Aria Roberts",
    "Christopher Turner",
    "Zoe Phillips",
    "Nathan Parker",
    "Victoria Evans",
    "Ryan Edwards",
    "Hannah Collins",
    "Jack Stewart",
  ];

  List<String> programmingLanguages = [
    "Python",
    "Java",
    "C",
    "C++",
    "C#",
    "Dart",
    "Kotlin",
    "Swift",
    "Go",
    "Rust",
    "JavaScript",
    "TypeScript",
    "PHP",
    "Ruby",
    "Scala",
    "Perl",
    "Lua",
    "R",
    "MATLAB",
    "Julia",
  ];
  //creating objects contestants and their problems

  List<Contestant> contestantsObjects = [];

  Random rnd = Random();

  bool notOk;

  for (int i = 0; i < contestants.length; i++) {
    List<Problem> problems = [];

    //new set for every contestant so the languages dont repeat
    Set<int> randomIndexes = {};

    for (int j = 0; j < 6; j++) {
      int randomGrade = rnd.nextInt(101);

      int randomIndex;
      do {
        randomIndex = rnd.nextInt(programmingLanguages.length);
        notOk = randomIndexes.contains(randomIndex);
      } while (notOk);
      randomIndexes.add(randomIndex);

      problems.add(
        Problem(j + 1, programmingLanguages[randomIndex], randomGrade),
      );
    }
    List<String> nameTemp = contestants[i].split(' ');

    contestantsObjects.add(
      Contestant((nameTemp[0]), (nameTemp[1]), i + 1, problems),
    );
  }

  for (var contestant in contestantsObjects) {
    contestant.printCodeNameForAContestant();
    contestant.printSubjectsGrades();
  }
  //3
  //user inputs if they want to change a set a different value for specific score of a problem of a contestant

  String nameInput;
  int? inputContestantCode;
  int? inputSubject;
  int? inputGrade;
  Contestant? cTemp;
  String yesNo;
  notOk = true;

  do {
    do {
      List<String> tempName = [];
      do {
        stdout.write(
          '\nPlease type the first and last name of a contestant that you would like to change his/her score on a subject to a different one (ex. John Smith). ',
        );
        nameInput = (stdin.readLineSync() ?? '').trim();
        tempName = nameInput.split(' ');

        notOk = nameInput.isEmpty || tempName.length != 2;
        if (notOk) {
          print('\nInvalid name.');
        }
      } while (notOk);

      notOk = true;
      for (var contestant in contestantsObjects) {
        if (contestant.getName().toLowerCase() == tempName[0].toLowerCase() &&
            contestant.getLastName().toLowerCase() ==
                tempName[1].toLowerCase()) {
          notOk = false;
          print('\nContestant found');
          cTemp = contestant;
          break;
        }
      }
      if (notOk) {
        print('Contestant not found');
      }
    } while (notOk);

    do {
      do {
        stdout.write(
          '\nType the code of the contestant (1-${contestantsObjects.length}).  ',
        );
        String? input = stdin.readLineSync();

        inputContestantCode = int.tryParse(input ?? '');
        notOk =
            inputContestantCode == null ||
            inputContestantCode < 1 ||
            inputContestantCode > contestantsObjects.length;
        if (notOk) {
          print(
            '\nType a valid number between 1 & ${contestantsObjects.length}.',
          );
        }
      } while (notOk);

      if (inputContestantCode == cTemp!.getCode()) {
        print('Contestant\'s code is correct');
        notOk = false;
      } else {
        print('The code does not match the contestant\'s name.');
        notOk = true;
      }
    } while (notOk);

    do {
      stdout.write('\nType the number of the subject (1-6). ');
      String? input = stdin.readLineSync();

      inputSubject = int.tryParse(input ?? '');
      notOk = inputSubject == null || inputSubject < 1 || inputSubject > 6;
      if (notOk) {
        print('\nType a valid number between 1 & 6.');
      }
    } while (notOk);

    do {
      stdout.write('\nType the new score (0-100, integer number). ');
      String? input = stdin.readLineSync();

      inputGrade = int.tryParse(input ?? '');
      notOk = inputGrade == null || inputGrade < 0 || inputGrade > 100;
      if (notOk) {
        print('\nType an integer number between 0 & 100.');
      }
    } while (notOk);

    Problem problem = cTemp!.getProblems()[inputSubject! - 1];

    if (inputGrade! > problem.getGrade()) {
      problem.setGrade(inputGrade!);
      print('The score has been changed successfully');
    } else if (inputGrade == problem.getGrade()) {
      print('The new score is same as the one that has already been set');
    } else {
      print('The new score is smaller than the one already set.');
    }

    do {
      stdout.write(
        'Would you like to change the score to another contestant\'s subject? (y/n)',
      );
      yesNo = (stdin.readLineSync() ?? '').trim().toLowerCase();
    } while (yesNo != 'y' && yesNo != 'n');
  } while (yesNo != 'n');

  //5
  //only one time, after all the changes
  cTemp!.calculateTotalGrade(contestantsObjects);

  //4
  for (var contestant in contestantsObjects) {
    contestant.printCodeNameForAContestant();
    contestant.printSubjectsGrades();
    contestant.printTotalGrade();
  }

  //6
  //bigger total score first, if same total score then alphabetically
  contestantsObjects.sort((a, b) {
    if (a.getTotalGrade() == b.getTotalGrade()) {
      return a.getName().compareTo(b.getName());
    }
    return b.getTotalGrade().compareTo(a.getTotalGrade());
  });

  print('\nRanking');
  cTemp!.printNameAndTotalGrade(contestantsObjects);

  //7
  //ranking for every subject
  for (int subject = 1; subject <= 6; subject++) {
    List<Contestant> contWithSameSubject = [];
    contWithSameSubject.addAll(contestantsObjects);

    contWithSameSubject.sort((a, b) {
      int gradeA = a.getProblems()[subject - 1].getGrade();
      int gradeB = b.getProblems()[subject - 1].getGrade();
      if (gradeA == gradeB) {
        return a.getName().compareTo(b.getName());
      }
      return gradeB.compareTo(gradeA);
    });

    print('\nRanking for subject $subject');
    cTemp!.printNameAndGradeOnASubject(contWithSameSubject, subject);
  }
}
