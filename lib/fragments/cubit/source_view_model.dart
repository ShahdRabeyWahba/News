import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news/fragments/cubit/source_states.dart';

class SourceViewModel extends Cubit<SourceStates>{
SourceViewModel():super(SourceLoadingStates());
}