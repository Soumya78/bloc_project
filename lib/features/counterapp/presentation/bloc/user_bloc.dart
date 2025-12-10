import 'package:bloc/bloc.dart';
import 'package:simpleblocapp/features/counterapp/data/respository/userrespository.dart';
import 'package:simpleblocapp/features/counterapp/presentation/bloc/events/user_events.dart';
import 'package:simpleblocapp/features/counterapp/presentation/bloc/states/user_states.dart';

class UserBloc extends Bloc<UserEvent, UserState> {
  final Userrespository userRepository;

  UserBloc({required this.userRepository}) : super(UserInitial()) {
    on<FetchUserEvent>((event, emit) async {
      emit(UserLoading());
      try {
        final user = await userRepository.fetchUsers();
        emit(UserLoaded(user));
      } catch (e) {
        emit(UserError('Failed to fetch user data'));
      }
    });

    on<RefreshUserEvent>((event, emit) async {
      emit(UserLoading());
      try {
        // Add a small delay to show the loading state
        await Future.delayed(const Duration(seconds: 1));
        final user = await userRepository.fetchUsers();
        emit(UserLoaded(user));
      } catch (e) {
        emit(UserError('Failed to refresh user data'));
      }
    });
  }
}
