class LocalJob {
  final String id;
  final String titleFr;
  final String titleRn;
  final String categoryFr;
  final String categoryRn;
  final String location;
  final String durationFr;
  final String durationRn;
  final String payFr;
  final String payRn;
  final String descriptionFr;
  final String descriptionRn;

  const LocalJob({
    required this.id,
    required this.titleFr,
    required this.titleRn,
    required this.categoryFr,
    required this.categoryRn,
    required this.location,
    required this.durationFr,
    required this.durationRn,
    required this.payFr,
    required this.payRn,
    required this.descriptionFr,
    required this.descriptionRn,
  });
}

class YouthService {
  final String id;
  final String titleFr;
  final String titleRn;
  final String provider;
  final String location;
  final String rateFr;
  final String rateRn;
  final String descriptionFr;
  final String descriptionRn;

  const YouthService({
    required this.id,
    required this.titleFr,
    required this.titleRn,
    required this.provider,
    required this.location,
    required this.rateFr,
    required this.rateRn,
    required this.descriptionFr,
    required this.descriptionRn,
  });
}

class TradeCourse {
  final int number;
  final String titleFr;
  final String titleRn;
  final String domainFr;
  final String domainRn;
  final String duration;
  final List<String> stepsFr;
  final List<String> stepsRn;

  const TradeCourse({
    required this.number,
    required this.titleFr,
    required this.titleRn,
    required this.domainFr,
    required this.domainRn,
    required this.duration,
    required this.stepsFr,
    required this.stepsRn,
  });
}

class BusinessIdea {
  final String titleFr;
  final String titleRn;
  final String sectorFr;
  final String sectorRn;
  final String summaryFr;
  final String summaryRn;
  final List<String> needsFr;
  final List<String> needsRn;

  const BusinessIdea({
    required this.titleFr,
    required this.titleRn,
    required this.sectorFr,
    required this.sectorRn,
    required this.summaryFr,
    required this.summaryRn,
    required this.needsFr,
    required this.needsRn,
  });
}

const List<LocalJob> initialLocalJobs = [
  LocalJob(
    id: 'J1',
    titleFr: 'Aide agricole — désherbage et entretien',
    titleRn: 'Gufasha mu murima — kubagara no gukorera imirima',
    categoryFr: 'Agriculture & Élevage',
    categoryRn: 'Uburimyi n’Ubworozi',
    location: 'Mugere — Zone agricole',
    durationFr: '2 jours',
    durationRn: 'Iminsi 2',
    payFr: 'Rémunération à convenir avec l’agriculteur',
    payRn: 'Impembo yumvikanywe n’umurimyi',
    descriptionFr: 'Désherbage et entretien d’une parcelle de cultures maraîchères. Horaires confirmés avant le début.',
    descriptionRn: 'Kubagara no gukorera umurima w’imboga. Amasaha yemezwa imbere yo gutangura.',
  ),
  LocalJob(
    id: 'J2',
    titleFr: 'Aide chantier & manutention',
    titleRn: 'Gufasha ku nyubakwa no kwikorera ibikoresho',
    categoryFr: 'Construction & Entretien',
    categoryRn: 'Ubwubatsi',
    location: 'Mugere — Centre',
    durationFr: '3 jours',
    durationRn: 'Iminsi 3',
    payFr: 'Paiement journalier confirmé',
    payRn: 'Impembo ya buri musi',
    descriptionFr: 'Transport de matériaux, préparation de mortier et aide aux maçons qualifiés.',
    descriptionRn: 'Kuzana ibikoresho no gufasha abafundi.',
  ),
  LocalJob(
    id: 'J3',
    titleFr: 'Livraison locale de marchandises',
    titleRn: 'Gushikana ibidandazwa aho bikenewe',
    categoryFr: 'Commerce & Services',
    categoryRn: 'Ubudandaji',
    location: 'Mugere — Marché',
    durationFr: 'Mission ponctuelle',
    durationRn: 'Igikorwa c’akanya gato',
    payFr: 'Selon distance et charge',
    payRn: 'Bikurikije urugendo',
    descriptionFr: 'Livraison de petits colis et denrées alimentaires entre le marché et les boutiques locales.',
    descriptionRn: 'Gushikana ibidandazwa mu mangazini.',
  ),
  LocalJob(
    id: 'J4',
    titleFr: 'Saisie de documents & affiches',
    titleRn: 'Kwandika impapuro kuri orodinateri',
    categoryFr: 'Services numériques',
    categoryRn: 'Ubuhinga bwa none',
    location: 'Mugere / À distance',
    durationFr: '1 journée',
    durationRn: 'Umunsi 1',
    payFr: 'Tarif par document',
    payRn: 'Kuri buri rupapuro',
    descriptionFr: 'Mise en page de documents simples et création d’une affiche de sensibilisation.',
    descriptionRn: 'Gutegura impapuro n’ivyapa vyo kumenyesha.',
  ),
];

const List<YouthService> initialYouthServices = [
  YouthService(
    id: 'S1',
    titleFr: 'Réparation de téléphones',
    titleRn: 'Gukora amaterefone yapfuye',
    provider: 'Jean Bosco N.',
    location: 'Mugere — Centre',
    rateFr: 'Tarif selon diagnostic',
    rateRn: 'Bikurikije ingorane',
    descriptionFr: 'Diagnostic, remplacement d’écrans, connecteurs de charge et entretien courant.',
    descriptionRn: 'Gupima no gukora amaterefone.',
  ),
  YouthService(
    id: 'S2',
    titleFr: 'Couture et réparation de vêtements',
    titleRn: 'Kudoda no gusanasana impuzu',
    provider: 'Claudine M.',
    location: 'Mugere — Quartier Est',
    rateFr: 'Tarif accessible',
    rateRn: 'Igiciro ciza',
    descriptionFr: 'Confection de tenues simples, ourlets et réparations rapides.',
    descriptionRn: 'Kudoda impuzu no kuzisanasana.',
  ),
  YouthService(
    id: 'S3',
    titleFr: 'Entretien de jardins & parcelles',
    titleRn: 'Gukorera imirima n’ubusitani',
    provider: 'Équipe Jeunes Verts',
    location: 'Mugere',
    rateFr: 'Devis selon surface',
    rateRn: 'Bikurikije ubutaka',
    descriptionFr: 'Désherbage, arrosage, taille et préparation des sols pour les ménages.',
    descriptionRn: 'Kubagara no kuvomera imirima.',
  ),
];

const List<TradeCourse> tradeCoursesList = [
  TradeCourse(
    number: 1,
    titleFr: 'Production maraîchère moderne',
    titleRn: 'Uburimyi bw’imboga bugezweho',
    domainFr: 'Agriculture',
    domainRn: 'Uburimyi',
    duration: '25 min',
    stepsFr: [
      'Choisir une parcelle ensoleillée et préparer le sol avec du compost naturel.',
      'Respecter l’espacement des plants et un arrosage régulier matin ou soir.',
      'Récolter au bon moment et vendre localement sur le marché de Mugere.',
    ],
    stepsRn: [
      'Hitamwo ahantu hari izuba, utegure ubutaka n’ifumbire y’ikimera.',
      'Vomera mu gitondo canke ku mugoroba.',
      'Imbura neza kandi udandaze kw’isoko ry’i Mugere.',
    ],
  ),
  TradeCourse(
    number: 2,
    titleFr: 'Petit élevage de poulets',
    titleRn: 'Ubworozi buto bw’inkoko',
    domainFr: 'Élevage',
    domainRn: 'Ubworozi',
    duration: '20 min',
    stepsFr: [
      'Construire un poulailler propre, sec et bien aéré.',
      'Assurer une alimentation équilibrée et de l’eau propre en permanence.',
      'Prévenir les maladies par l’hygiène quotidienne et le suivi vétérinaire.',
    ],
    stepsRn: [
      'Ubakisha inzu y’inkoko isukuye kandi itanyorwa.',
      'Ziha imfungurwa nziza n’amazi meza iminsi yose.',
      'Zikingire indwara biciye mw’isuku.',
    ],
  ),
  TradeCourse(
    number: 3,
    titleFr: 'Initiation aux compétences numériques',
    titleRn: 'Ubuhinga bwa none n’ubudandaji kuri terefone',
    domainFr: 'Numérique',
    domainRn: 'Ubuhinga',
    duration: '20 min',
    stepsFr: [
      'Présenter clairement ses services avec un titre et un prix indicatif.',
      'Prendre des photos nettes de ses réalisations pour rassurer les clients.',
      'Gérer ses revenus et dépenses simplement dans un cahier ou dans l’app.',
    ],
    stepsRn: [
      'Menyesha neza igikorwa cawe n’igiciro.',
      'Fata amafoto meza y’ivyo ukora.',
      'Cunga neza amahera yinjira n’asohoka.',
    ],
  ),
];

const List<BusinessIdea> businessIdeasList = [
  BusinessIdea(
    titleFr: 'Fabrication de compost & pépinière',
    titleRn: 'Gukora ifumbire y’ikimera n’imivyaro y’ibiti',
    sectorFr: 'Environnement',
    sectorRn: 'Ibidukikije',
    summaryFr: 'Valoriser les déchets organiques locaux pour produire du compost et vendre des plants aux agriculteurs.',
    summaryRn: 'Gukoresha ibisigazwa vy’ibimera mu gukora ifumbire.',
    needsFr: [
      'Un petit espace ombragé.',
      'Déchets organiques, eau et outils de base (pelle, arrosoir).',
      'Sachets pour les plants.',
    ],
    needsRn: [
      'Ahantu hatoya hari igitutu.',
      'Ibisigazwa vy’ibimera n’amazi.',
      'Udusaho two gutera imivyaro.',
    ],
  ),
  BusinessIdea(
    titleFr: 'Atelier de fabrication de savon',
    titleRn: 'Gukora isabune yo kumesa',
    sectorFr: 'Transformation & Artisanat',
    sectorRn: 'Ubukorikori',
    summaryFr: 'Production artisanale de savon ménager à vendre dans les boutiques et ménages de Mugere.',
    summaryRn: 'Gukora isabune yo kudandaza mu mihana.',
    needsFr: [
      'Formation pratique et respect strict des règles de sécurité (gants, lunettes).',
      'Matières premières locales et moules simples.',
      'Emballage simple et prix accessible.',
    ],
    needsRn: [
      'Inyigisho no kwikingira neza.',
      'Ibikoresho vyo gukora isabune.',
      'Igiciro kibereye bose.',
    ],
  ),
];
