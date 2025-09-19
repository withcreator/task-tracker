import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'calendar_activity_event.dart';
part 'calendar_activity_state.dart';

class CalendarActivityBloc extends Bloc<CalendarActivityEvent, CalendarActivityState> {
  CalendarActivityBloc() : super(CalendarActivityInitial()) {
    on<CalendarActivityEvent>((event, emit) {
      // TODO: implement event handler
    });
  }
}
