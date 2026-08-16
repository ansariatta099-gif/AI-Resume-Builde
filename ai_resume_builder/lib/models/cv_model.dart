import 'dart:typed_data';

class CVModel {
  String fullName;
  String jobTitle;
  String email;
  String phone;
  String location;
  String about;
  String education;
  String experience;
  String skills;
  String projects;

  // Multiple profile images
  List<Uint8List> profileImages;

  CVModel({
    this.fullName = '',
    this.jobTitle = '',
    this.email = '',
    this.phone = '',
    this.location = '',
    this.about = '',
    this.education = '',
    this.experience = '',
    this.skills = '',
    this.projects = '',
    this.profileImages = const [],
  });
}