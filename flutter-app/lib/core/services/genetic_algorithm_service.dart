import 'dart:math' as math;
import 'dart:collection';
import '../models/course.dart';
import '../models/schedule.dart';

class ScheduleGene {
  final String courseId;
  final TimeSlot timeSlot;
  final String classroom;

  ScheduleGene({
    required this.courseId,
    required this.timeSlot,
    required this.classroom,
  });

  ScheduleGene copyWith({
    String? courseId,
    TimeSlot? timeSlot,
    String? classroom,
  }) {
    return ScheduleGene(
      courseId: courseId ?? this.courseId,
      timeSlot: timeSlot ?? this.timeSlot,
      classroom: classroom ?? this.classroom,
    );
  }
}

class ScheduleChromosome {
  final List<ScheduleGene> genes;
  double fitness = 0.0;

  ScheduleChromosome({required this.genes});

  ScheduleChromosome copyWith({List<ScheduleGene>? genes}) {
    return ScheduleChromosome(genes: genes ?? List.from(this.genes));
  }
}

class GeneticAlgorithmService {
  static const int populationSize = 100;
  static const int maxGenerations = 500;
  static const double crossoverRate = 0.8;
  static const double mutationRate = 0.1;
  static const double elitismRate = 0.1;

  final math.Random _random = math.Random();
  final List<String> availableClassrooms;
  final List<TimeSlot> availableTimeSlots;

  GeneticAlgorithmService({
    required this.availableClassrooms,
    required this.availableTimeSlots,
  });

  List<TimeSlot> _generateDefaultTimeSlots() {
    final slots = <TimeSlot>[];
    for (final day in DayOfWeek.values.take(5)) {
      for (int hour = 8; hour < 18; hour += 2) {
        slots.add(TimeSlot(
          day: day,
          startHour: hour,
          startMinute: 0,
          endHour: hour + 2,
          endMinute: 0,
        ));
      }
    }
    return slots;
  }

  Future<Schedule> generateOptimalSchedule(
    String userId,
    List<Course> courses,
  ) async {
    final timeSlots = availableTimeSlots.isNotEmpty ? availableTimeSlots : _generateDefaultTimeSlots();
    final classrooms = availableClassrooms.isNotEmpty ? availableClassrooms : ['Room A', 'Room B', 'Room C', 'Lab 1', 'Lab 2'];

    final population = _initializePopulation(courses, timeSlots, classrooms);

    for (int generation = 0; generation < maxGenerations; generation++) {
      _evaluatePopulation(population);

      if (_getBestFitness(population) >= 0.95) {
        break;
      }

      final newPopulation = _evolvePopulation(population, timeSlots, classrooms);
      population.clear();
      population.addAll(newPopulation);
    }

    _evaluatePopulation(population);
    final bestChromosome = _getBestChromosome(population);

    return _chromosomeToSchedule(userId, bestChromosome, courses);
  }

  List<ScheduleChromosome> _initializePopulation(
    List<Course> courses,
    List<TimeSlot> timeSlots,
    List<String> classrooms,
  ) {
    final population = <ScheduleChromosome>[];

    for (int i = 0; i < populationSize; i++) {
      final genes = <ScheduleGene>[];

      for (final course in courses) {
        genes.add(ScheduleGene(
          courseId: course.id,
          timeSlot: timeSlots[_random.nextInt(timeSlots.length)],
          classroom: classrooms[_random.nextInt(classrooms.length)],
        ));
      }

      population.add(ScheduleChromosome(genes: genes));
    }

    return population;
  }

  void _evaluatePopulation(List<ScheduleChromosome> population) {
    for (final chromosome in population) {
      chromosome.fitness = _calculateFitness(chromosome);
    }
  }

  double _calculateFitness(ScheduleChromosome chromosome) {
    double fitness = 1.0;
    int conflicts = 0;
    int totalPairs = 0;

    for (int i = 0; i < chromosome.genes.length; i++) {
      for (int j = i + 1; j < chromosome.genes.length; j++) {
        totalPairs++;
        final gene1 = chromosome.genes[i];
        final gene2 = chromosome.genes[j];

        if (gene1.timeSlot.conflictsWith(gene2.timeSlot) && gene1.classroom == gene2.classroom) {
          conflicts++;
        }
      }
    }

    if (totalPairs > 0) {
      fitness -= (conflicts / totalPairs) * 0.8;
    }

    final classroomUtilization = _calculateClassroomUtilization(chromosome);
    fitness += classroomUtilization * 0.1;

    final timeDistribution = _calculateTimeDistribution(chromosome);
    fitness += timeDistribution * 0.1;

    return math.max(0.0, fitness);
  }

  double _calculateClassroomUtilization(ScheduleChromosome chromosome) {
    final classroomUsage = <String, int>{};

    for (final gene in chromosome.genes) {
      classroomUsage[gene.classroom] = (classroomUsage[gene.classroom] ?? 0) + 1;
    }

    if (classroomUsage.isEmpty) return 0.0;

    final maxUsage = classroomUsage.values.reduce((a, b) => a > b ? a : b);
    final minUsage = classroomUsage.values.reduce((a, b) => a < b ? a : b);

    return maxUsage > 0 ? 1.0 - ((maxUsage - minUsage) / maxUsage) : 1.0;
  }

  double _calculateTimeDistribution(ScheduleChromosome chromosome) {
    final dayUsage = <DayOfWeek, int>{};

    for (final gene in chromosome.genes) {
      dayUsage[gene.timeSlot.day] = (dayUsage[gene.timeSlot.day] ?? 0) + 1;
    }

    if (dayUsage.isEmpty) return 0.0;

    final maxUsage = dayUsage.values.reduce((a, b) => a > b ? a : b);
    final minUsage = dayUsage.values.reduce((a, b) => a < b ? a : b);

    return maxUsage > 0 ? 1.0 - ((maxUsage - minUsage) / maxUsage) : 1.0;
  }

  List<ScheduleChromosome> _evolvePopulation(
    List<ScheduleChromosome> population,
    List<TimeSlot> timeSlots,
    List<String> classrooms,
  ) {
    population.sort((a, b) => b.fitness.compareTo(a.fitness));

    final newPopulation = <ScheduleChromosome>[];
    final eliteCount = (populationSize * elitismRate).round();

    for (int i = 0; i < eliteCount; i++) {
      newPopulation.add(population[i].copyWith());
    }

    while (newPopulation.length < populationSize) {
      final parent1 = _tournamentSelection(population);
      final parent2 = _tournamentSelection(population);

      final children = _crossover(parent1, parent2);

      for (final child in children) {
        if (newPopulation.length < populationSize) {
          _mutate(child, timeSlots, classrooms);
          newPopulation.add(child);
        }
      }
    }

    return newPopulation;
  }

  ScheduleChromosome _tournamentSelection(List<ScheduleChromosome> population) {
    const tournamentSize = 5;
    ScheduleChromosome best = population[_random.nextInt(population.length)];

    for (int i = 1; i < tournamentSize; i++) {
      final candidate = population[_random.nextInt(population.length)];
      if (candidate.fitness > best.fitness) {
        best = candidate;
      }
    }

    return best;
  }

  List<ScheduleChromosome> _crossover(
    ScheduleChromosome parent1,
    ScheduleChromosome parent2,
  ) {
    if (_random.nextDouble() > crossoverRate) {
      return [parent1.copyWith(), parent2.copyWith()];
    }

    final crossoverPoint = _random.nextInt(parent1.genes.length);

    final child1Genes = <ScheduleGene>[
      ...parent1.genes.take(crossoverPoint),
      ...parent2.genes.skip(crossoverPoint),
    ];

    final child2Genes = <ScheduleGene>[
      ...parent2.genes.take(crossoverPoint),
      ...parent1.genes.skip(crossoverPoint),
    ];

    return [
      ScheduleChromosome(genes: child1Genes),
      ScheduleChromosome(genes: child2Genes),
    ];
  }

  void _mutate(
    ScheduleChromosome chromosome,
    List<TimeSlot> timeSlots,
    List<String> classrooms,
  ) {
    for (int i = 0; i < chromosome.genes.length; i++) {
      if (_random.nextDouble() < mutationRate) {
        if (_random.nextBool()) {
          chromosome.genes[i] = chromosome.genes[i].copyWith(
            timeSlot: timeSlots[_random.nextInt(timeSlots.length)],
          );
        } else {
          chromosome.genes[i] = chromosome.genes[i].copyWith(
            classroom: classrooms[_random.nextInt(classrooms.length)],
          );
        }
      }
    }
  }

  double _getBestFitness(List<ScheduleChromosome> population) {
    return population.map((c) => c.fitness).reduce((a, b) => a > b ? a : b);
  }

  ScheduleChromosome _getBestChromosome(List<ScheduleChromosome> population) {
    return population.reduce((a, b) => a.fitness > b.fitness ? a : b);
  }

  Schedule _chromosomeToSchedule(
    String userId,
    ScheduleChromosome chromosome,
    List<Course> courses,
  ) {
    final items = <ScheduleItem>[];

    for (final gene in chromosome.genes) {
      final course = courses.firstWhere((c) => c.id == gene.courseId);
      items.add(ScheduleItem(
        id: DateTime.now().millisecondsSinceEpoch.toString() + _random.nextInt(1000).toString(),
        courseId: course.id,
        courseName: course.name,
        courseCode: course.code,
        classroom: gene.classroom,
        timeSlot: gene.timeSlot,
        teacherId: course.teacherId,
        createdAt: DateTime.now(),
      ));
    }

    return Schedule(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      userId: userId,
      items: items,
      isGenerated: true,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
  }
}