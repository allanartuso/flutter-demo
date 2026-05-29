import 'package:flutter_application_1/shared/data-model/common/base_model.dart';
import 'package:flutter_application_1/shared/data-model/form/form_repository.dart';
import 'package:flutter_application_1/shared/utils/store/form/models/form_state.dart';

abstract class AbstractFormEffects<RESOURCE extends ResourceDto,
    CREATE_RESOURCE extends Dto, STATE extends FormState<RESOURCE>> {
  final FormRepository<RESOURCE, CREATE_RESOURCE> repository;
  final STATE state;

  AbstractFormEffects({required this.repository, required this.state});

  void reset() {
    state.reset();
  }

  Future<void> load(String id) async {
    state.onLoading();
    try {
      final data = await repository.loadResource(id);
      state.onSuccess(data);
    } catch (error) {
      state.onFailed(error.toString());
    }
  }

  Future<void> save(RESOURCE resource) async {
    state.onLoading();
    try {
      final data = await repository.saveResource(resource);
      state.onSuccess(data);
    } catch (error) {
      state.onFailed(error.toString());
    }
  }

  Future<void> create(CREATE_RESOURCE resource) async {
    state.onLoading();
    try {
      final data = await repository.createResource(resource);
      state.onSuccess(data);
    } catch (error) {
      state.onFailed(error.toString());
    }
  }

  Future<void> delete(String id) async {
    state.onLoading();
    try {
      await repository.deleteResource(id);
      state.onSuccess(null);
    } catch (error) {
      state.onFailed(error.toString());
    }
  }
}
