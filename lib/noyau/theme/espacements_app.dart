/// Espacements et rayons RESEAUTAGE — tokens du design system v1.0
class EspacementsApp {
  EspacementsApp._();

  // ---- Gouttières / marges ----
  static const double gutterXs = 4;
  static const double gutterSm = 8;
  static const double gutterMd = 12;
  static const double gutterLg = 16;
  static const double gutterXl = 24;
  static const double section = 28;
  static const double pageMargin = 20;
  static const double navClearance = 104;

  // ---- Rayons ----
  static const double rXs = 6;
  static const double rSm = 10;
  static const double rDefault = 14;
  static const double rMd = 16;
  static const double rLg = 20;
  static const double rXl = 24;
  static const double rFull = 9999;

  // ---- Alias courts (utilisés dans les composants) ----
  static const double xs = gutterXs;
  static const double s = gutterSm;
  static const double m = gutterMd;
  static const double l = gutterLg;
  static const double xl = gutterXl;
  static const double xxl = section;
  static const double paddingEcran = pageMargin;

  static const double rayonS = rSm;
  static const double rayonM = rDefault;
  static const double rayonL = rMd;
  static const double rayonXL = rLg;
  static const double rayonPilule = rFull;
}