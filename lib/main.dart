import 'package:flutter/material.dart';
import 'package:github_mobile/di/dependency_injection.dart';
import 'package:github_mobile/github_mobile_app/github_mobile_app.dart';

void main() {
  DependencyInjection().configureDependencies();
  runApp( const GithubMobileApp());
}

