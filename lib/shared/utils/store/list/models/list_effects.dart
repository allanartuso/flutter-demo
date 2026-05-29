import 'package:flutter_application_1/shared/data-access/rest/request_utils.dart';
import 'package:flutter_application_1/shared/data-model/common/base_model.dart';
import 'package:flutter_application_1/shared/data-model/common/filtering/filtering_options.dart';
import 'package:flutter_application_1/shared/data-model/common/filtering/request_options.dart';
import 'package:flutter_application_1/shared/data-model/list/list_repository.dart';
import 'package:flutter_application_1/shared/utils/store/list/models/list_state.dart';
import 'package:signals/signals.dart';

abstract class AbstractListEffects<RESOURCE, PARAMS extends Dto,
    STATE extends ListState<RESOURCE, PARAMS>> {
  final ListRepository<RESOURCE, PARAMS> repository;
  final STATE state;
  final bool cacheable;

  final cancelableLoad = RequestUtils().cancelableRequest;
  final cancelableSearch = RequestUtils().cancelableRequest;

  AbstractListEffects(
      {required this.repository, required this.state, this.cacheable = false});

  Future<void> load() async {
    state.isLoading.value = true;

    try {
      final data = await cancelableLoad(
        (cancelToken) => repository.loadResources(
          state.requestOptions.value,
          cancelToken: cancelToken,
          cacheable: cacheable,
        ),
      );

      batch(() {
        state.resources.value = data;
        state.isLoading.value = false;
        state.error.value = '';
      });
    } catch (error) {
      batch(() {
        state.error.value = error.toString();
        state.isLoading.value = false;
        state.resources.value = [];
      });
    }
  }

  Future<void> search() async {
    state.isLoading.value = true;

    try {
      final data =
          await cancelableSearch((cancelToken) => repository.searchResources(
                state.requestOptions.value,
                cancelToken: cancelToken,
                cacheable: cacheable,
              ));
      batch(() {
        state.resources.value = data;
        state.isLoading.value = false;
        state.error.value = '';
      });
    } catch (error) {
      batch(() {
        state.error.value = error.toString();
        state.isLoading.value = false;
        state.resources.value = [];
      });
    }
  }

  Future<void> changeParams(PARAMS params) async {
    setParams(params);
    return load();
  }

  Future<void> changeSearchOptions(SearchOptions searchOptions) async {
    setSearchOptions(searchOptions);
    await search();
  }

  void setParams(PARAMS params) async {
    state.requestOptions.value = RequestOptions(
        pageOptions: state.requestOptions.value.pageOptions,
        sortOptions: state.requestOptions.value.sortOptions,
        searchOptions: state.requestOptions.value.searchOptions,
        requestParameters: params);
  }

  void setSearchOptions(SearchOptions searchOptions) async {
    state.requestOptions.value = RequestOptions(
        pageOptions: state.requestOptions.value.pageOptions,
        sortOptions: state.requestOptions.value.sortOptions,
        searchOptions: searchOptions,
        requestParameters: state.requestOptions.value.requestParameters);
  }
}
