import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _kLocaleStorageKey = '__locale_key__';

class FFLocalizations {
  FFLocalizations(this.locale);

  final Locale locale;

  static FFLocalizations of(BuildContext context) =>
      Localizations.of<FFLocalizations>(context, FFLocalizations)!;

  static List<String> languages() => ['es', 'en'];

  static late SharedPreferences _prefs;
  static Future initialize() async =>
      _prefs = await SharedPreferences.getInstance();
  static Future storeLocale(String locale) =>
      _prefs.setString(_kLocaleStorageKey, locale);
  static Locale? getStoredLocale() {
    final locale = _prefs.getString(_kLocaleStorageKey);
    return locale != null && locale.isNotEmpty ? createLocale(locale) : null;
  }

  String get languageCode => locale.toString();
  String? get languageShortCode =>
      _languagesWithShortCode.contains(locale.toString())
          ? '${locale.toString()}_short'
          : null;
  int get languageIndex => languages().contains(languageCode)
      ? languages().indexOf(languageCode)
      : 0;

  String getText(String key) =>
      (kTranslationsMap[key] ?? {})[locale.toString()] ?? '';

  String getVariableText({
    String? esText = '',
    String? enText = '',
  }) =>
      [esText, enText][languageIndex] ?? '';

  static const Set<String> _languagesWithShortCode = {
    'ar',
    'az',
    'ca',
    'cs',
    'da',
    'de',
    'dv',
    'en',
    'es',
    'et',
    'fi',
    'fr',
    'gr',
    'he',
    'hi',
    'hu',
    'it',
    'km',
    'ku',
    'mn',
    'ms',
    'no',
    'pt',
    'ro',
    'ru',
    'rw',
    'sv',
    'th',
    'uk',
    'vi',
  };
}

/// Used if the locale is not supported by GlobalMaterialLocalizations.
class FallbackMaterialLocalizationDelegate
    extends LocalizationsDelegate<MaterialLocalizations> {
  const FallbackMaterialLocalizationDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<MaterialLocalizations> load(Locale locale) async =>
      SynchronousFuture<MaterialLocalizations>(
        const DefaultMaterialLocalizations(),
      );

  @override
  bool shouldReload(FallbackMaterialLocalizationDelegate old) => false;
}

/// Used if the locale is not supported by GlobalCupertinoLocalizations.
class FallbackCupertinoLocalizationDelegate
    extends LocalizationsDelegate<CupertinoLocalizations> {
  const FallbackCupertinoLocalizationDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<CupertinoLocalizations> load(Locale locale) =>
      SynchronousFuture<CupertinoLocalizations>(
        const DefaultCupertinoLocalizations(),
      );

  @override
  bool shouldReload(FallbackCupertinoLocalizationDelegate old) => false;
}

class FFLocalizationsDelegate extends LocalizationsDelegate<FFLocalizations> {
  const FFLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<FFLocalizations> load(Locale locale) =>
      SynchronousFuture<FFLocalizations>(FFLocalizations(locale));

  @override
  bool shouldReload(FFLocalizationsDelegate old) => false;
}

Locale createLocale(String language) => language.contains('_')
    ? Locale.fromSubtags(
        languageCode: language.split('_').first,
        scriptCode: language.split('_').last,
      )
    : Locale(language);

bool _isSupportedLocale(Locale locale) {
  final language = locale.toString();
  return FFLocalizations.languages().contains(
    language.endsWith('_')
        ? language.substring(0, language.length - 1)
        : language,
  );
}

final kTranslationsMap = <Map<String, Map<String, String>>>[
  // CrearCuenta
  {
    '6wv7km0h': {
      'es': 'Crear Cuenta',
      'en': 'Create Account',
    },
    'yrzzuoh6': {
      'es': 'Correo',
      'en': 'Email',
    },
    '5yk62jln': {
      'es': 'Contraseña',
      'en': 'Password',
    },
    'lyttaes4': {
      'es': 'Confirmar Contraseña',
      'en': 'Confirm Password',
    },
    '1za37qdk': {
      'es': 'Crear Cuenta',
      'en': 'Create Account',
    },
    'm39kd45v': {
      'es': 'Crear con Google',
      'en': 'Create with Google',
    },
    '0x2ah1bf': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // InicioSesion
  {
    '2w07jpkd': {
      'es': 'Correo',
      'en': 'Email',
    },
    'ma8ufxip': {
      'es': 'TextField',
      'en': '',
    },
    'swrshnps': {
      'es': 'Contraseña',
      'en': 'Password',
    },
    'k8l8juep': {
      'es': 'TextField',
      'en': '',
    },
    'qugodp6t': {
      'es': 'Iniciar Sesión',
      'en': 'Log In',
    },
    '539xqelx': {
      'es': 'Continuar con Google',
      'en': 'Continue with Google',
    },
    'qboz1i7t': {
      'es': 'Iniciar Sesión',
      'en': 'Log In',
    },
    'i7w2i8z3': {
      'es': 'Inicio',
      'en': 'Home',
    },
  },
  // FormVoluntariados
  {
    'lvgawjoi': {
      'es': 'Crea un Voluntariado',
      'en': 'Create a volunteer',
    },
    'eljlqei8': {
      'es': 'Nombre del Voluntariado:',
      'en': 'Volunteer´s name',
    },
    'zgb2z4fw': {
      'es': 'Escribe aquí...',
      'en': 'Write here..',
    },
    'bnlieohb': {
      'es': 'Organización encargada:',
      'en': 'Organization name',
    },
    'g767kh93': {
      'es': 'Escribe aquí...',
      'en': 'Write here...',
    },
    '074aieyo': {
      'es': 'Duracion en Horas ',
      'en': 'Hours',
    },
    'vrykypwo': {
      'es': 'Descripción:',
      'en': 'Description',
    },
    'mx5mpxqj': {
      'es': 'Escribe aquí...',
      'en': 'Write here...',
    },
    'gsyuvwwk': {
      'es': 'Requisitos:',
      'en': 'Requirements',
    },
    'ffygy5ih': {
      'es': 'Escribe aquí...',
      'en': 'Write here...',
    },
    '946ntunr': {
      'es': 'Seleccionar Fecha/Hora',
      'en': 'Select Date',
    },
    '9mvf3l2w': {
      'es': 'Publicar',
      'en': '',
    },
    '2u4gu9e1': {
      'es': 'P',
      'en': '',
    },
  },
  // FormPasantias
  {
    '6czmn2sg': {
      'es': 'Crea una Práctica Profesional',
      'en': '',
    },
    'f8qwnyu7': {
      'es': 'Nombre d la práctica profesional',
      'en': '',
    },
    'n641axdf': {
      'es': 'Escribe aquí...',
      'en': '',
    },
    'kr38fuz4': {
      'es': 'Organización encargada:',
      'en': '',
    },
    '4bkxxvov': {
      'es': 'Escribe aquí...',
      'en': '',
    },
    'xh3af5qs': {
      'es': 'Duracion en Horas ',
      'en': '',
    },
    'yrrszgh4': {
      'es': 'Descripción:',
      'en': '',
    },
    '9fbbzjir': {
      'es': 'Escribe aquí...',
      'en': '',
    },
    'zuw5fhye': {
      'es': 'Requisitos:',
      'en': '',
    },
    'eoqyh1pu': {
      'es': 'Escribe aquí...',
      'en': '',
    },
    'vyc73sbe': {
      'es': 'Seleccionar Fecha/Hora',
      'en': '',
    },
    'd0texvug': {
      'es': 'Publicar',
      'en': '',
    },
    'tmg7vaj0': {
      'es': 'P',
      'en': '',
    },
  },
  // CREATEpage
  {
    'yiw72psu': {
      'es': '¿Qué vas a publicar?',
      'en': '',
    },
    'rpab7twl': {
      'es': 'Voluntariado',
      'en': 'Volunteer',
    },
    'nekgn58a': {
      'es': 'Oferta de Trabajo',
      'en': 'Job offer',
    },
    'p08fhoz9': {
      'es': 'Pasantía / Práctica Profesional',
      'en': 'Internship',
    },
    'oemmf961': {
      'es': 'Solicitud de un servicio',
      'en': 'Require a service',
    },
    'exs1vtj1': {
      'es': 'Create',
      'en': '',
    },
  },
  // FormTrabajo
  {
    'trbjeirb': {
      'es': 'Oferta de Trabajo',
      'en': '',
    },
    'pz0hlcv8': {
      'es': 'Nombre del Trabajo',
      'en': '',
    },
    'o1uz2uo4': {
      'es': 'Escribe aquí...',
      'en': '',
    },
    'zeqjhbb0': {
      'es': 'Organización encargada:',
      'en': '',
    },
    'iv3cqcko': {
      'es': 'Escribe aquí...',
      'en': '',
    },
    'rorkdpwv': {
      'es': 'Descripción:',
      'en': '',
    },
    'pf7ifujc': {
      'es': 'Escribe aquí...',
      'en': '',
    },
    'tns3irpg': {
      'es': 'Requisitos:',
      'en': '',
    },
    '28dz3wr5': {
      'es': 'Escribe aquí...',
      'en': '',
    },
    'mxrpi32r': {
      'es': 'Seleccionar Fecha/Hora',
      'en': '',
    },
    '4jkhil9t': {
      'es': 'Publicar',
      'en': '',
    },
    '6um06fc9': {
      'es': 'P',
      'en': '',
    },
  },
  // home
  {
    'xsbjql7b': {
      'es': 'Voluntariados',
      'en': '',
    },
    'x2l0201a': {
      'es': 'Pasantías',
      'en': '',
    },
    '4zzuh8e2': {
      'es': 'Trabajo',
      'en': '',
    },
    'cqqurvbz': {
      'es': 'Servicios',
      'en': '',
    },
    'u2sjshuy': {
      'es': '',
      'en': '',
    },
    'qbzce78e': {
      'es': 'Más  información',
      'en': '',
    },
    '09jbvmh7': {
      'es':
          'HSBC is getting back into consumer lending in the us according to...',
      'en': '',
    },
    'r010tion': {
      'es': 'Jackson Hewiit',
      'en': '',
    },
    'ihpknddf': {
      'es': '24',
      'en': '',
    },
    'y9d47pi5': {
      'es': '12h',
      'en': '',
    },
    'lcpo89v6': {
      'es': 'Read Now',
      'en': '',
    },
    'du19argn': {
      'es': 'Más  información',
      'en': '',
    },
    'gtck2ulv': {
      'es':
          'HSBC is getting back into consumer lending in the us according to...',
      'en': '',
    },
    'g8ilw9ms': {
      'es': 'Jackson Hewiit',
      'en': '',
    },
    '1mmfc7hs': {
      'es': '24',
      'en': '',
    },
    'dyx4x9kp': {
      'es': '12h',
      'en': '',
    },
    'mafkm7xn': {
      'es': 'Read Now',
      'en': '',
    },
    '7v01hlmk': {
      'es': 'Más  información',
      'en': '',
    },
    'cnlyb51c': {
      'es':
          'HSBC is getting back into consumer lending in the us according to...',
      'en': '',
    },
    '4dvqo5j1': {
      'es': 'Jackson Hewiit',
      'en': '',
    },
    'rp59wvam': {
      'es': '24',
      'en': '',
    },
    '35hmpnd3': {
      'es': '12h',
      'en': '',
    },
    'vk8a6la4': {
      'es': 'Read Now',
      'en': '',
    },
    'k1hwgy0v': {
      'es': 'Más  información',
      'en': '',
    },
    'sboe5gk0': {
      'es':
          'HSBC is getting back into consumer lending in the us according to...',
      'en': '',
    },
    'v56jgdq8': {
      'es': 'Jackson Hewiit',
      'en': '',
    },
    'ml3mfr98': {
      'es': '24',
      'en': '',
    },
    'miqdsi33': {
      'es': '12h',
      'en': '',
    },
    '5d8cj3qt': {
      'es': 'Read Now',
      'en': '',
    },
    '8mlx9wh4': {
      'es': 'Home',
      'en': '',
    },
  },
  // WelcomePage
  {
    'khegy0gm': {
      'es': 'Iniciar seción',
      'en': '',
    },
    'e8tyjeu6': {
      'es': 'Crear Cuenta',
      'en': '',
    },
    'icj0250o': {
      'es': 'Home',
      'en': '',
    },
  },
  // CrearPerfilDatos
  {
    'hd9cr14s': {
      'es': 'Complete your profile',
      'en': '',
    },
    'tk23xmzr': {
      'es': 'Full Name',
      'en': '',
    },
    '2z0mgy25': {
      'es': 'Phone Number',
      'en': '',
    },
    'x8mg5799': {
      'es': 'Short Description / Biography',
      'en': '',
    },
    'zcwt8o8w': {
      'es': 'Tell us a bit about yourself...',
      'en': '',
    },
    'acxy7z9i': {
      'es': 'Work or Volunteer Experience',
      'en': '',
    },
    'vp8dzch0': {
      'es': 'Describe your previous experience...',
      'en': '',
    },
    'gpn27ti3': {
      'es': 'Skills and Abilities',
      'en': '',
    },
    '0s6t9yp5': {
      'es': 'List your skills and abilities...',
      'en': '',
    },
    'skf3ajr0': {
      'es': 'Select your role',
      'en': '',
    },
    '9lbcrr0t': {
      'es': 'Search roles...',
      'en': '',
    },
    '5bibae8j': {
      'es': 'User Role',
      'en': '',
    },
    'lxuoldk0': {
      'es': 'Voluntario',
      'en': '',
    },
    'vuju4145': {
      'es': 'Practicante',
      'en': '',
    },
    '58n3podu': {
      'es': 'Empresa',
      'en': '',
    },
    'j4tlzpei': {
      'es': 'Contratista',
      'en': '',
    },
    '6nmie4dw': {
      'es': 'Trabajador',
      'en': '',
    },
    '4lyb3osx': {
      'es': 'Guardar cambios',
      'en': '',
    },
  },
  // MyUserProfile
  {
    'wk5hjgyn': {
      'es': 'Email',
      'en': '',
    },
    'ny4mqury': {
      'es': 'Phone',
      'en': '',
    },
    'ckk6o8q3': {
      'es': 'About Me',
      'en': '',
    },
    'p4xxg5np': {
      'es': 'Description',
      'en': '',
    },
    'g8xlbsbz': {
      'es': 'Experience',
      'en': '',
    },
    'o3cmhvbz': {
      'es': 'Skills',
      'en': '',
    },
    'tikr1g93': {
      'es': 'Editar perfil',
      'en': '',
    },
    '7e0wj5xs': {
      'es': 'Mi Perfil',
      'en': '',
    },
    'dqowb80n': {
      'es': 'Mi Perfil',
      'en': 'My profile',
    },
  },
  // EditMyProfilePage
  {
    'dfu2z4cp': {
      'es': 'Editar Perfil',
      'en': '',
    },
    'ga90jddd': {
      'es': 'Nombre Completo',
      'en': '',
    },
    'xy9ck2sm': {
      'es': 'Nombre completo',
      'en': '',
    },
    'i4t7bf7l': {
      'es': 'Número de Teléfono',
      'en': '',
    },
    'q8gefk1b': {
      'es': 'Teléfono',
      'en': '',
    },
    'hbzsogz9': {
      'es': 'Descripción',
      'en': '',
    },
    '4gd0tupg': {
      'es': 'Escribe una breve descripción sobre ti',
      'en': '',
    },
    '9gjb106x': {
      'es': 'Experiencia',
      'en': '',
    },
    '46p7wqo6': {
      'es': 'Detalla tu experiencia laboral o voluntaria',
      'en': '',
    },
    'lx2byvvh': {
      'es': 'Habilidades',
      'en': '',
    },
    '3h1sd4na': {
      'es': 'Enumera tus habilidades separadas por comas',
      'en': '',
    },
    'tapguh2a': {
      'es': 'Rol',
      'en': '',
    },
    'do0oea23': {
      'es': 'Selecciona tu rol',
      'en': '',
    },
    'ed3bra7o': {
      'es': 'Buscar...',
      'en': '',
    },
    'ctngqyxj': {
      'es': 'Voluntario',
      'en': '',
    },
    'goggus03': {
      'es': 'Empleador',
      'en': '',
    },
    'uy305lwt': {
      'es': 'Administrador',
      'en': '',
    },
    'pzo29kp0': {
      'es': 'Guardar cambios',
      'en': '',
    },
  },
  // Misanunciorueba
  {
    'jgpf0z76': {
      'es': 'Mis Anuncios',
      'en': '',
    },
    'x1ixfoqy': {
      'es': 'Administra y edita las oportunidades que has publicado',
      'en': '',
    },
    '97st0qwz': {
      'es': 'Todos',
      'en': '',
    },
    '4fqxpkli': {
      'es': 'Activos',
      'en': '',
    },
    'saxoq0wj': {
      'es': 'Pausados',
      'en': '',
    },
    'e1vaavq6': {
      'es': 'Finalizados',
      'en': '',
    },
    '8jq1631t': {
      'es': 'Voluntariado Ambiental',
      'en': '',
    },
    'i13k0o8c': {
      'es': 'Voluntariado',
      'en': '',
    },
    'n56eogmz': {
      'es': 'Pausado',
      'en': '',
    },
    'pwuu7rig': {
      'es': 'Publicado: 3 de junio de 2023',
      'en': '',
    },
    'e5z6lna3': {
      'es': 'Ver Detalles',
      'en': '',
    },
    'dymfo7tu': {
      'es': 'Editar',
      'en': '',
    },
    '6gtffokl': {
      'es': 'Eliminar',
      'en': '',
    },
    '4sy7111n': {
      'es': 'Pasantía en Marketing Digital',
      'en': '',
    },
    'ourukikd': {
      'es': 'Pasantía',
      'en': '',
    },
    '5hdhtlv8': {
      'es': 'Finalizado',
      'en': '',
    },
    'h1pu4qg8': {
      'es': 'Publicado: 20 de abril de 2023',
      'en': '',
    },
    '0jx9a1jh': {
      'es': 'Ver Detalles',
      'en': '',
    },
    '1mmssqjx': {
      'es': 'Editar',
      'en': '',
    },
    'luykbi2d': {
      'es': 'Eliminar',
      'en': '',
    },
  },
  // DetalleVoluntariado
  {
    'gd0kyd2e': {
      'es': 'Voluntariado',
      'en': '',
    },
    '5ugjpawp': {
      'es': 'Contacto',
      'en': '',
    },
    'ulp8cl1d': {
      'es': 'Organización Encargada',
      'en': '',
    },
    'q1fchz75': {
      'es': 'Detalles de la oportunidad',
      'en': '',
    },
    'ulvp3j8f': {
      'es': 'Fecha y hora',
      'en': '',
    },
    'hp34vzmo': {
      'es': 'Descripción',
      'en': '',
    },
    'kv89r89g': {
      'es': 'Requisitos',
      'en': '',
    },
    'rarrn5ba': {
      'es': 'Duración en horas',
      'en': '',
    },
    'v9ti8spz': {
      'es': 'Solicitar Unirse',
      'en': '',
    },
    'dr4rbef4': {
      'es': 'Más Información',
      'en': '',
    },
    '0gjc7wuv': {
      'es': 'Mi Perfil',
      'en': '',
    },
  },
  // DetalleServicio
  {
    '8ipwzyd0': {
      'es': 'Servicio Solicitado',
      'en': 'Required service',
    },
    'c49brv6f': {
      'es': 'Contacto',
      'en': '',
    },
    'anux77o0': {
      'es': 'Usuario solicitante',
      'en': 'User name',
    },
    'q7emrw8n': {
      'es': 'Detalles de la oportunidad',
      'en': '',
    },
    'ycw0gru6': {
      'es': 'Fecha y hora',
      'en': '',
    },
    '4dwk4f0t': {
      'es': 'Descripción',
      'en': '',
    },
    'dxq3014v': {
      'es': 'Requisitos',
      'en': '',
    },
    '02s95iuv': {
      'es': 'Solicitar Unirse',
      'en': '',
    },
    '17fsd3xv': {
      'es': 'Más Información',
      'en': '',
    },
    'nyhq7k2n': {
      'es': 'Mi Perfil',
      'en': '',
    },
  },
  // DetallePasantia
  {
    'r2aoayai': {
      'es': 'Práctica Profesional',
      'en': '',
    },
    'lp4n73zu': {
      'es': 'Contacto',
      'en': '',
    },
    'n0ovekme': {
      'es': 'Organización Encargada',
      'en': '',
    },
    'xyz5sktg': {
      'es': 'Detalles de la oportunidad',
      'en': '',
    },
    '9b5ygd2y': {
      'es': 'Fecha y hora',
      'en': '',
    },
    '3r7w39t2': {
      'es': 'Descripción',
      'en': '',
    },
    'kcxxou9v': {
      'es': 'Requisitos',
      'en': '',
    },
    '8e4b6re1': {
      'es': 'Solicitar Unirse',
      'en': '',
    },
    'jp3dr64r': {
      'es': 'Más Información',
      'en': '',
    },
    'jbwnjclq': {
      'es': 'Mi Perfil',
      'en': '',
    },
  },
  // MisANUNCIOS
  {
    'flo5izw5': {
      'es': 'Voluntariados',
      'en': '',
    },
    'qiitvux9': {
      'es': 'Pasantías',
      'en': '',
    },
    '3q13jiv8': {
      'es': 'Trabajos',
      'en': '',
    },
    '1zg2bd2v': {
      'es': 'Servicios',
      'en': '',
    },
    '7nx3xr1r': {
      'es': 'VER',
      'en': '',
    },
    'wti6g1gs': {
      'es': 'Delete',
      'en': '',
    },
    '23m61dxy': {
      'es': 'VER',
      'en': '',
    },
    '8bjirx4u': {
      'es': 'Delete',
      'en': '',
    },
    'pa5r669y': {
      'es': 'VER',
      'en': '',
    },
    'jh5620f5': {
      'es': 'Delete',
      'en': '',
    },
    'ni4r8vsy': {
      'es': 'VER',
      'en': '',
    },
    'rfxq2c6d': {
      'es': 'Delete',
      'en': '',
    },
    '8ywlp9jd': {
      'es': 'Mis Anuncios',
      'en': '',
    },
    'vmdfac3v': {
      'es': 'Manage',
      'en': '',
    },
  },
  // CrearCuentaCopy
  {
    '2ukfg35d': {
      'es': 'Crear Cuenta',
      'en': '',
    },
    'rnqo5nim': {
      'es': 'Correo',
      'en': '',
    },
    'ud0l08nd': {
      'es': 'TextField',
      'en': '',
    },
    'x4vg87hn': {
      'es': 'Contraseña',
      'en': '',
    },
    'qg448xy8': {
      'es': 'TextField',
      'en': '',
    },
    'pov3tt47': {
      'es': 'Confirmar Contraseña',
      'en': '',
    },
    '1ivhc5ka': {
      'es': 'TextField',
      'en': '',
    },
    '5vzvi0aw': {
      'es': 'Crear Cuenta',
      'en': '',
    },
    '0c9xdfcy': {
      'es': 'Home',
      'en': '',
    },
  },
  // DetalleUser
  {
    'yewi6enn': {
      'es': 'Télefono / Celular',
      'en': 'Phone number',
    },
    'o4gyay4p': {
      'es': 'Correo',
      'en': 'email',
    },
    'ltso4pep': {
      'es': 'Más información',
      'en': 'More Info',
    },
    'dnxxqqbm': {
      'es': 'Descripción',
      'en': '',
    },
    '5qtjl2n2': {
      'es': 'Experiencia',
      'en': '',
    },
    'jyvv09dq': {
      'es': 'Habilidades',
      'en': '',
    },
    '4oam3nz1': {
      'es': 'Más Información',
      'en': '',
    },
    'rwwyf1z6': {
      'es': 'Mi Perfil',
      'en': '',
    },
  },
  // FormServicio
  {
    '3k5v4e4q': {
      'es': 'Solicitud de un servicio',
      'en': 'Service Request',
    },
    '8judvslq': {
      'es': 'Nombre del servicio requerido',
      'en': 'Name of the service required',
    },
    'agjpxex1': {
      'es': 'Escribe aquí...',
      'en': '',
    },
    'esfv38ef': {
      'es': 'Número o correo de contacto:',
      'en': '',
    },
    'alpd2vg2': {
      'es': 'Escribe aquí...',
      'en': '',
    },
    'rz8t1oeb': {
      'es': 'Descripción:',
      'en': '',
    },
    'c83qzj2l': {
      'es': 'Escribe aquí...',
      'en': '',
    },
    'hwya62em': {
      'es': 'Requisitos:',
      'en': '',
    },
    'ugu9qrh3': {
      'es': 'Escribe aquí...',
      'en': '',
    },
    'mb3dxpp9': {
      'es': 'Seleccionar Fecha/Hora',
      'en': '',
    },
    'thcaq14z': {
      'es': 'Publicar',
      'en': '',
    },
    'gnr6e9j0': {
      'es': 'P',
      'en': '',
    },
  },
  // detalleTrabajo
  {
    'du8apnb9': {
      'es': 'Trabajo',
      'en': '',
    },
    '1y6gkqnf': {
      'es': 'Contacto',
      'en': '',
    },
    '8etsj5t7': {
      'es': 'Organización Encargada',
      'en': '',
    },
    'jurzanvs': {
      'es': 'Detalles de la oportunidad',
      'en': '',
    },
    '5hgh662y': {
      'es': 'Fecha y hora',
      'en': '',
    },
    'zvt7q2mf': {
      'es': 'Descripción',
      'en': '',
    },
    'rmcddyst': {
      'es': 'Requisitos',
      'en': '',
    },
    'qrq285gb': {
      'es': 'Solicitar Unirse',
      'en': '',
    },
    'ti089cx4': {
      'es': 'Más Información',
      'en': '',
    },
    'hcb1e7vs': {
      'es': 'Mi Perfil',
      'en': '',
    },
  },
  // map
  {
    'kz1uqjkk': {
      'es': 'Oportunidades Cercanas',
      'en': 'near oportunities',
    },
    'szlydgla': {
      'es': 'Map',
      'en': '',
    },
  },
  // PERFILActionSheetSimple
  {
    'n2642o8k': {
      'es': 'Editar Perfil',
      'en': '',
    },
    'zo7lj1py': {
      'es': 'Cerrar sesión',
      'en': '',
    },
    '2sdadfte': {
      'es': 'Crear Nueva Oportunidad',
      'en': '',
    },
    '53tdl5fi': {
      'es': 'Manejar mis oportunidades',
      'en': '',
    },
  },
  // AlertWorkInpPROGRESS
  {
    '4e3ede1f': {
      'es': 'Cerrar',
      'en': 'close',
    },
    '4uhqyb9j': {
      'es':
          'Lo sentimos,\n esta función todavía no está disponible.\nSeguimos trabajando para mejorar BEEWORK.',
      'en':
          'Sorry this function is not working yet. We are still working on this.',
    },
  },
  // Miscellaneous
  {
    'f753e4ho': {
      'es': '',
      'en': '',
    },
    'rhp30ffa': {
      'es': '',
      'en': '',
    },
    'dnqfn07m': {
      'es': '',
      'en': '',
    },
    'gvjfn3kf': {
      'es': '',
      'en': '',
    },
    'q0o6husm': {
      'es': '',
      'en': '',
    },
    'aris5786': {
      'es': '',
      'en': '',
    },
    'csfgvbzu': {
      'es': '',
      'en': '',
    },
    'm7ocp9gu': {
      'es': '',
      'en': '',
    },
    's8lpgp3g': {
      'es': '',
      'en': '',
    },
    'um7r2738': {
      'es': '',
      'en': '',
    },
    '9d9cma97': {
      'es': '',
      'en': '',
    },
    't5sufus1': {
      'es': '',
      'en': '',
    },
    'kizlfq36': {
      'es': '',
      'en': '',
    },
    '5plyy2e7': {
      'es': '',
      'en': '',
    },
    'cinggzx2': {
      'es': '',
      'en': '',
    },
    'dj2nxzxo': {
      'es': '',
      'en': '',
    },
    'yjakm6l1': {
      'es': '',
      'en': '',
    },
    '27pw4vrr': {
      'es': '',
      'en': '',
    },
    '5lcca48v': {
      'es': '',
      'en': '',
    },
    '42jsael9': {
      'es': '',
      'en': '',
    },
    '8p4he8bp': {
      'es': '',
      'en': '',
    },
    'hkjc8d2g': {
      'es': '',
      'en': '',
    },
    'soscbd74': {
      'es': '',
      'en': '',
    },
    '49lr6ccs': {
      'es': '',
      'en': '',
    },
    'pbfioc29': {
      'es': '',
      'en': '',
    },
  },
].reduce((a, b) => a..addAll(b));
