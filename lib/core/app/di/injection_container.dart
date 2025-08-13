import 'package:di_lesson/features/random_fox/data/repos/random_fox_repo_impl.dart';
import 'package:di_lesson/features/random_fox/data/sourse/random_fox_remote_datasource.dart';
import 'package:di_lesson/features/random_fox/domain/repos/random_fox_repo.dart';
import 'package:di_lesson/features/random_fox/domain/usecase/get_random_fox_usecase.dart';
import 'package:di_lesson/features/random_fox/presentation/provider/fox_provider.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

part 'injection_container.main.dart';
