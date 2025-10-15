import 'package:fieldnote/core/utils/result.dart';
import 'package:fieldnote/domain/entities/project.dart';

abstract class ProjectRepository {
  Future<Result<List<Project>>> getProjects();
  
  Future<Result<Project>> getProject(String id);
  
  Future<Result<void>> createProject(Project project);
  
  Future<Result<void>> updateProject(Project project);
  
  Future<Result<void>> deleteProject(String id);
}
