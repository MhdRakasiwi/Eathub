class UnboaridingContent {
  String image;
  String title;
  String description;
  UnboaridingContent(
      {required this.description, required this.image, required this.title});
}

List<UnboaridingContent> contents = [
  UnboaridingContent(
      description: 'Pick your food from our menu\n More Than 35 time',
      image: "images/back3.jpg",
      title: 'Select from Our\n     Best Menu'),
  UnboaridingContent(
      description:
          'You can pay cash on delivery and\n Card payment is available',
      image: "images/back2.png",
      title: 'Easy and Online\n       Payment'),
  UnboaridingContent(
      description: 'Deliver your food at your\nDoorstep',
      image: "images/back1.jpg",
      title: 'Quick Delivery at\n   your Doorstep')
];
