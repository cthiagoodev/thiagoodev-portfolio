import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portfolio_web/core/di/injection.dart';
import 'package:portfolio_web/features/about/domain/usecases/get_about_use_case.dart';
import 'package:portfolio_web/features/about/presentation/bloc/about_cubit.dart';
import 'package:portfolio_web/features/about/presentation/bloc/about_state.dart';
import 'package:portfolio_web/features/about/presentation/widgets/about_hero.dart';
import 'package:portfolio_web/features/about/presentation/widgets/about_section.dart';
import 'package:portfolio_web/features/education/domain/usecases/get_educations_use_case.dart';
import 'package:portfolio_web/features/education/presentation/bloc/education_cubit.dart';
import 'package:portfolio_web/features/education/presentation/bloc/education_state.dart';
import 'package:portfolio_web/features/education/presentation/widgets/education_section.dart';
import 'package:portfolio_web/features/navigation/presentation/widgets/floating_dock.dart';
import 'package:portfolio_web/features/projects/domain/usecases/get_projects_use_case.dart';
import 'package:portfolio_web/features/projects/presentation/bloc/projects_cubit.dart';
import 'package:portfolio_web/features/projects/presentation/bloc/projects_state.dart';
import 'package:portfolio_web/features/projects/presentation/widgets/projects_section.dart';
import 'package:portfolio_web/features/skills/domain/usecases/get_skills_use_case.dart';
import 'package:portfolio_web/features/skills/presentation/bloc/skills_cubit.dart';
import 'package:portfolio_web/features/skills/presentation/bloc/skills_state.dart';
import 'package:portfolio_web/features/skills/presentation/widgets/skills_section.dart';
import 'package:portfolio_web/features/social_contacts/domain/usecases/get_social_contacts_use_case.dart';
import 'package:portfolio_web/features/social_contacts/presentation/bloc/social_contacts_cubit.dart';
import 'package:portfolio_web/features/social_contacts/presentation/bloc/social_contacts_state.dart';
import 'package:portfolio_web/features/talks_events/domain/usecases/get_talk_events_use_case.dart';
import 'package:portfolio_web/features/talks_events/presentation/bloc/talks_events_cubit.dart';
import 'package:portfolio_web/features/talks_events/presentation/bloc/talks_events_state.dart';
import 'package:portfolio_web/features/talks_events/presentation/widgets/talks_events_section.dart';
import 'package:portfolio_web/features/work_experience/domain/usecases/get_work_experiences_use_case.dart';
import 'package:portfolio_web/features/work_experience/presentation/bloc/work_experience_cubit.dart';
import 'package:portfolio_web/features/work_experience/presentation/bloc/work_experience_state.dart';
import 'package:portfolio_web/features/work_experience/presentation/widgets/work_experience_section.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AboutCubit>(
          create: (_) => AboutCubit(injection<GetAboutUseCase>())..load(),
        ),
        BlocProvider<SocialContactsCubit>(
          create: (_) =>
              SocialContactsCubit(injection<GetSocialContactsUseCase>())
                ..load(),
        ),
        BlocProvider<WorkExperienceCubit>(
          create: (_) =>
              WorkExperienceCubit(injection<GetWorkExperiencesUseCase>())
                ..load(),
        ),
        BlocProvider<EducationCubit>(
          create: (_) =>
              EducationCubit(injection<GetEducationsUseCase>())..load(),
        ),
        BlocProvider<SkillsCubit>(
          create: (_) => SkillsCubit(injection<GetSkillsUseCase>())..load(),
        ),
        BlocProvider<ProjectsCubit>(
          create: (_) => ProjectsCubit(injection<GetProjectsUseCase>())..load(),
        ),
        BlocProvider<TalksEventsCubit>(
          create: (_) =>
              TalksEventsCubit(injection<GetTalkEventsUseCase>())..load(),
        ),
      ],
      child: const HomeView(),
    );
  }
}

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToTop() {
    if (!_scrollController.hasClients) {
      return;
    }
    _scrollController.animateTo(
      0,
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      body: Stack(
        children: [
          SingleChildScrollView(
            controller: _scrollController,
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 720),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(24, 48, 24, 112),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      BlocBuilder<AboutCubit, AboutState>(
                        builder: (context, state) {
                          if (state is! AboutLoaded) {
                            return const SizedBox.shrink();
                          }
                          final summary = state.about.text?.trim();
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              AboutHero(about: state.about),
                              if (summary != null && summary.isNotEmpty) ...[
                                const SizedBox(height: 56),
                                AboutSection(
                                  heading: 'Sobre',
                                  summary: summary,
                                ),
                              ],
                              const SizedBox(height: 56),
                            ],
                          );
                        },
                      ),
                      Text(
                        'Experiência Profissional',
                        style: theme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: colorScheme.onSurface,
                        ),
                      ),
                      const SizedBox(height: 20),
                      BlocBuilder<WorkExperienceCubit, WorkExperienceState>(
                        builder: (context, state) {
                          final items = state is WorkExperienceLoaded
                              ? state.groups
                              : const [];
                          return WorkExperienceSection(
                            items: items.cast(),
                            presentLabel: 'Atual',
                          );
                        },
                      ),
                      const SizedBox(height: 56),
                      BlocBuilder<EducationCubit, EducationState>(
                        builder: (context, state) {
                          final items = state is EducationLoaded
                              ? state.items
                              : const [];
                          return EducationSection(
                            heading: 'Formação',
                            items: items.cast(),
                          );
                        },
                      ),
                      const SizedBox(height: 56),
                      BlocBuilder<SkillsCubit, SkillsState>(
                        builder: (context, state) {
                          final items = state is SkillsLoaded
                              ? state.skills
                              : const [];
                          return SkillsSection(
                            heading: 'Habilidades',
                            skills: items.cast(),
                          );
                        },
                      ),
                      const SizedBox(height: 56),
                      BlocBuilder<ProjectsCubit, ProjectsState>(
                        builder: (context, state) {
                          final items = state is ProjectsLoaded
                              ? state.projects
                              : const [];
                          return ProjectsSection(
                            label: 'Meus Projetos',
                            heading: 'Projetos em destaque',
                            text: 'Conheça alguns dos projetos que desenvolvi.',
                            projects: items.cast(),
                          );
                        },
                      ),
                      const SizedBox(height: 56),
                      BlocBuilder<TalksEventsCubit, TalksEventsState>(
                        builder: (context, state) {
                          final items = state is TalksEventsLoaded
                              ? state.items
                              : const [];
                          return TalksEventsSection(
                            label: 'Palestras e Eventos',
                            heading: 'Palestras e Eventos',
                            text: 'Conteúdos, palestras e participações em eventos.',
                            items: items.cast(),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 16,
            child: Center(
              child: BlocBuilder<SocialContactsCubit, SocialContactsState>(
                builder: (context, state) {
                  final contacts = state is SocialContactsLoaded
                      ? state.contacts
                      : const [];
                  return FloatingDock(
                    socialContacts: contacts.cast(),
                    onHomeTap: _scrollToTop,
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
