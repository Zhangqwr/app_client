import 'package:cs2go_app/routes/auth_route_guard.dart';
import 'package:cs2go_app/routes/event_tracker_auth_route_guard.dart';
import 'package:cs2go_app/routes/routers.gr.dart';

final appRouter = AppRouter(
    authGuard: AuthGuard(), eventTrackerAutoGuard: EventTrackerAutoGuard());
