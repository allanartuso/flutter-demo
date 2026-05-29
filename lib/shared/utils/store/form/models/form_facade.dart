import 'package:flutter_application_1/shared/data-model/common/base_model.dart';
import 'package:flutter_application_1/shared/utils/store/form/models/form_effects.dart';
import 'package:flutter_application_1/shared/utils/store/form/models/form_state.dart';

abstract class AbstractFormFacade<RESOURCE extends ResourceDto,
    CREATE_RESOURCE extends Dto, STATE extends FormState<RESOURCE>> {
  AbstractFormEffects<RESOURCE, CREATE_RESOURCE, STATE> effects;

  STATE get state => effects.state;

  AbstractFormFacade({required this.effects});

  RESOURCE? selectResource() {
    return effects.state.resource.value;
  }

  bool selectIsLoading() {
    return effects.state.isLoading.value;
  }

  String selectError() {
    return effects.state.error.value;
  }

  bool isReady() {
    return effects.state.isLoading.value == false &&
        effects.state.resource.value != null;
  }

  void reset() {
    effects.reset();
  }

  Future<void> load(String id) {
    return effects.load(id);
  }

  Future<void> save(RESOURCE resource) {
    return effects.save(resource);
  }

  Future<void> create(CREATE_RESOURCE resource) {
    return effects.create(resource);
  }

  Future<void> delete(String id) {
    return effects.delete(id);
  }
}
