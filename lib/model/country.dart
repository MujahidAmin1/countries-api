class Country {
  final String? name;
  final List<String>? topLevelDomain;
  final String? alpha2Code;
  final String? alpha3Code;
  final List<String>? callingCodes;
  final String? capital;
  final List<String>? altSpellings;
  final String? subregion;
  final String? region;
  final int? population;
  final List<double>? latlng;
  final String? demonym;
  final double? area;
  final List<String>? timezones;
  final List<String>? borders;
  final String? nativeName;
  final String? numericCode;
  final Flags? flags;
  final List<Currency>? currencies;
  final List<Language>? languages;
  final Translations? translations;
  final String? flag;
  final List<RegionalBloc>? regionalBlocs;
  final String? cioc;
  final bool? independent;

  Country({
    this.name,
    this.topLevelDomain,
    this.alpha2Code,
    this.alpha3Code,
    this.callingCodes,
    this.capital,
    this.altSpellings,
    this.subregion,
    this.region,
    this.population,
    this.latlng,
    this.demonym,
    this.area,
    this.timezones,
    this.borders,
    this.nativeName,
    this.numericCode,
    this.flags,
    this.currencies,
    this.languages,
    this.translations,
    this.flag,
    this.regionalBlocs,
    this.cioc,
    this.independent,
  });

  factory Country.fromJson(Map<String, dynamic> json) {
    return Country(
      name: json['name'],
      topLevelDomain: (json['topLevelDomain'] as List?)?.map((e) => e.toString()).toList(),
      alpha2Code: json['alpha2Code'],
      alpha3Code: json['alpha3Code'],
      callingCodes: (json['callingCodes'] as List?)?.map((e) => e.toString()).toList(),
      capital: json['capital'],
      altSpellings: (json['altSpellings'] as List?)?.map((e) => e.toString()).toList(),
      subregion: json['subregion'],
      region: json['region'],
      population: json['population'],
      latlng: (json['latlng'] as List?)?.map((e) => (e as num).toDouble()).toList(),
      demonym: json['demonym'],
      area: (json['area'] as num?)?.toDouble(),
      timezones: (json['timezones'] as List?)?.map((e) => e.toString()).toList(),
      borders: (json['borders'] as List?)?.map((e) => e.toString()).toList(),
      nativeName: json['nativeName'],
      numericCode: json['numericCode'],
      flags: json['flags'] != null ? Flags.fromJson(json['flags']) : null,
      currencies: (json['currencies'] as List?)
          ?.map((e) => Currency.fromJson(e))
          .toList(),
      languages: (json['languages'] as List?)
          ?.map((e) => Language.fromJson(e))
          .toList(),
      translations: json['translations'] != null
          ? Translations.fromJson(json['translations'])
          : null,
      flag: json['flag'],
      regionalBlocs: (json['regionalBlocs'] as List?)
          ?.map((e) => RegionalBloc.fromJson(e))
          .toList(),
      cioc: json['cioc'],
      independent: json['independent'],
    );
  }
}

class Flags {
  final String? svg;
  final String? png;

  Flags({this.svg, this.png});

  factory Flags.fromJson(Map<String, dynamic> json) {
    return Flags(
      svg: json['svg'],
      png: json['png'],
    );
  }
}

class Currency {
  final String? code;
  final String? name;
  final String? symbol;

  Currency({this.code, this.name, this.symbol});

  factory Currency.fromJson(Map<String, dynamic> json) {
    return Currency(
      code: json['code'],
      name: json['name'],
      symbol: json['symbol'],
    );
  }
}

class Language {
  final String? iso6391;
  final String? iso6392;
  final String? name;
  final String? nativeName;

  Language({
    this.iso6391,
    this.iso6392,
    this.name,
    this.nativeName,
  });

  factory Language.fromJson(Map<String, dynamic> json) {
    return Language(
      iso6391: json['iso639_1'],
      iso6392: json['iso639_2'],
      name: json['name'],
      nativeName: json['nativeName'],
    );
  }
}

class Translations {
  final String? br;
  final String? pt;
  final String? nl;
  final String? hr;
  final String? fa;
  final String? de;
  final String? es;
  final String? fr;
  final String? ja;
  final String? it;
  final String? hu;

  Translations({
    this.br,
    this.pt,
    this.nl,
    this.hr,
    this.fa,
    this.de,
    this.es,
    this.fr,
    this.ja,
    this.it,
    this.hu,
  });

  factory Translations.fromJson(Map<String, dynamic> json) {
    return Translations(
      br: json['br'],
      pt: json['pt'],
      nl: json['nl'],
      hr: json['hr'],
      fa: json['fa'],
      de: json['de'],
      es: json['es'],
      fr: json['fr'],
      ja: json['ja'],
      it: json['it'],
      hu: json['hu'],
    );
  }
}

class RegionalBloc {
  final String? acronym;
  final String? name;

  RegionalBloc({this.acronym, this.name});

  factory RegionalBloc.fromJson(Map<String, dynamic> json) {
    return RegionalBloc(
      acronym: json['acronym'],
      name: json['name'],
    );
  }
}