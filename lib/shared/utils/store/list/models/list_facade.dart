import 'package:flutter_application_1/shared/data-model/common/base_model.dart';
import 'package:flutter_application_1/shared/data-model/common/filtering/filtering_options.dart';
import 'package:flutter_application_1/shared/utils/store/list/models/list_effects.dart';
import 'package:flutter_application_1/shared/utils/store/list/models/list_state.dart';

abstract class ListFacade<T> {
  Future<void> load();
}

abstract class AbstractListFacade<RESOURCE, PARAMS extends Dto,
    STATE extends ListState<RESOURCE, PARAMS>> {
  AbstractListEffects<RESOURCE, PARAMS, STATE> effects;

  STATE get state => effects.state;

  AbstractListFacade({required this.effects});

  Future<void> load() async {
    await effects.load();
  }

  Future<void> search() async {
    await effects.search();
  }

  Future<void> changeParams(PARAMS filter) async {
    return effects.changeParams(filter);
  }

  void setParams(PARAMS filter) {
    effects.setParams(filter);
  }

  Future<void> changeSearchOptions(SearchOptions searchOptions) async {
    await effects.changeSearchOptions(searchOptions);
  }

  void setSearchOptions(SearchOptions searchOptions) {
    effects.setSearchOptions(searchOptions);
  }

  PARAMS? selectParams() {
    return state.requestOptions.value.requestParameters;
  }
}
