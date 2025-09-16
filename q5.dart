// Q5
// Create a class Book with private fields _title and _pages.
// - Add setters: reject empty titles and pages ≤ 0.
// - Add a getter title and a computed getter readingTime that assumes 2 minutes per page.
// - In main(), create a book, print its title and estimated reading time.
class Book {
  String _title = '';
  int _pages = 0;

  set title(String value) {
    if (value.isNotEmpty) {
      _title = value;
    } else {
      print('Invalid title');
    }
  }

  set pages(int value) {
    if (value > 0) {
      _pages = value;
    } else {
      print('Invalid number of pages');
    }
  }

  String get title => _title;
  int get readingTime => _pages * 2;
}

void main() {
  Book b = Book();

  b.title = 'The Dart Handbook';
  b.pages = 120;
  print('Title: ${b.title}');
  print('Estimated Reading Time: ${b.readingTime} minutes');

  b.title = '';
  b.pages = 0;
  print('Title: ${b.title}');
  print('Estimated Reading Time: ${b.readingTime} minutes');
}
