// ignore_for_file: file_names

class Diagnostic {
  late int id;
  late String? typePeau;
  late String? photoType;
  late String? etat;
  late String? effet;
  late String? mesBesoins;
  late String? jePrefereUtiliserDes;
  late String? consommationAlcool;
  late String? leSoleilEtMoi;
  late String? auToucherMaPeauEst;
  late String? maPreoccupationDuMoment;
  late String? jeSuisGenre;
  late String? age;
  late String? monTeintEst;
  late String? maPeauBrille;
  late String? mesPoresSont;
  late String? maPeauTiraille;
  late String? maPeauReagit;
  late String? jeSuisPlutot;
  late String? leTabacUneHistoire;
  late String? jeSuisEnceinte;
  late String? jeVis;
  late String? maJourneeTypique;
  late String? maConsommationDEau;
  late String? reduireLaPigmentation;
  late String? traiterLesBoutons;
  late String? soignierLeContourDesYeux;
  late String? auToucherDeSoleil;
  late String? monVentreGargouille;
  late String? jeSuisBarbe;
  late String? pourMeRaserLaBarbeJeSuisPlutot;
  late String? stressVousAvezDit;
  late String? leSportJeDiraisPlutt;
  late String? vousAvezDitRgime;
  late String? monRegimeActuelEst;
  late String? secheresse;
  late String? transpiration;
  late String? nettoyants;
  late String? deodorantsEn;
  late String? jeSensDesPicotementsIrritations;
  late String? mesCheveuxAuNaturel;
  late String? mesCheveuxSont1;
  late String? mesPointesSont;
  late String? mesCheveuxSont2;
  late String? mesCheveuxDeviennentGras;
  late String? mesCheveuxDeviennentGrasAuBout;
  late String? jeMeLaveLesCheveux;
  late String? meDemange;
  late String? mesCheveuxSontDenouable;
  late String? monCuirChevelu;
  late String? laLongueurDeVosCheveux;
  late String? uneRoutineDeCoiffage;
  late String? ageBotreBebe;
  late String? auToucherLaPeauDeVotreBebeEst;
  late String? sesPetitsSoucisDePeauAuQuotidien;
  late String? irritationDemangeaisons;
  late String? rougeurs;
  late String? laPeauDeVotreAngereagit;
  late String? enCettePeriodeVotreBebeEstExpose;
  late String? votreBebeADesTroublesDuSommeil;
  late String? laitVotreBebe;
  late String? jaiDesPellicules;
  late String? alaMaison;
  late String? jaiDesIrritationsSuiteAlUtilisationDes;

  Diagnostic({
    required this.id,
    this.typePeau,
    this.photoType,
    this.etat,
    this.effet,
    this.mesBesoins,
    this.jePrefereUtiliserDes,
    this.consommationAlcool,
    this.leSoleilEtMoi,
    this.auToucherMaPeauEst,
    this.maPreoccupationDuMoment,
    this.jeSuisGenre,
    this.age,
    this.monTeintEst,
    this.maPeauBrille,
    this.mesPoresSont,
    this.maPeauTiraille,
    this.maPeauReagit,
    this.jeSuisPlutot,
    this.leTabacUneHistoire,
    this.jeSuisEnceinte,
    this.jeVis,
    this.maJourneeTypique,
    this.maConsommationDEau,
    this.reduireLaPigmentation,
    this.traiterLesBoutons,
    this.soignierLeContourDesYeux,
    this.auToucherDeSoleil,
    this.monVentreGargouille,
    this.jeSuisBarbe,
    this.pourMeRaserLaBarbeJeSuisPlutot,
    this.stressVousAvezDit,
    this.leSportJeDiraisPlutt,
    this.vousAvezDitRgime,
    this.monRegimeActuelEst,
    this.secheresse,
    this.transpiration,
    this.nettoyants,
    this.deodorantsEn,
    this.jeSensDesPicotementsIrritations,
    this.mesCheveuxAuNaturel,
    this.mesCheveuxSont1,
    this.mesPointesSont,
    this.mesCheveuxSont2,
    this.mesCheveuxDeviennentGras,
    this.mesCheveuxDeviennentGrasAuBout,
    this.jeMeLaveLesCheveux,
    this.meDemange,
    this.mesCheveuxSontDenouable,
    this.monCuirChevelu,
    this.laLongueurDeVosCheveux,
    this.uneRoutineDeCoiffage,
    this.ageBotreBebe,
    this.auToucherLaPeauDeVotreBebeEst,
    this.sesPetitsSoucisDePeauAuQuotidien,
    this.irritationDemangeaisons,
    this.rougeurs,
    this.laPeauDeVotreAngereagit,
    this.enCettePeriodeVotreBebeEstExpose,
    this.votreBebeADesTroublesDuSommeil,
    this.laitVotreBebe,
    this.jaiDesPellicules,
    this.alaMaison,
    this.jaiDesIrritationsSuiteAlUtilisationDes,
  });

  factory Diagnostic.fromJson(Map<String, dynamic> json) => Diagnostic(
        id: json["id"],
        typePeau: json["typePeau"],
        photoType: json["photoType"],
        etat: json["etat"],
        effet: json["effet"],
        mesBesoins: json["mesBesoins"],
        jePrefereUtiliserDes: json["jePrefereUtiliserDes"],
        consommationAlcool: json["consommationAlcool"],
        leSoleilEtMoi: json["leSoleilEtMoi"],
        auToucherMaPeauEst: json["auToucherMaPeauEst"],
        maPreoccupationDuMoment: json["maPreoccupationDuMoment"],
        jeSuisGenre: json["jeSuisGenre"],
        age: json["age"],
        monTeintEst: json["monTeintEst"],
        maPeauBrille: json["maPeauBrille"],
        mesPoresSont: json["mesPoresSont"],
        maPeauTiraille: json["maPeauTiraille"],
        maPeauReagit: json["maPeauReagit"],
        jeSuisPlutot: json["jeSuisPlutot"],
        leTabacUneHistoire: json["leTabacUneHistoire"],
        jeSuisEnceinte: json["jeSuisEnceinte"],
        jeVis: json["jeVis"],
        maJourneeTypique: json["maJourneeTypique"],
        maConsommationDEau: json["maConsommationDEau"],
        reduireLaPigmentation: json["reduireLaPigmentation"],
        traiterLesBoutons: json["traiterLesBoutons"],
        soignierLeContourDesYeux: json["soignierLeContourDesYeux"],
        auToucherDeSoleil: json["auToucherDeSoleil"],
        monVentreGargouille: json["monVentreGargouille"],
        jeSuisBarbe: json["jeSuisBarbe"],
        pourMeRaserLaBarbeJeSuisPlutot: json["pourMeRaserLaBarbeJeSuisPlutot"],
        stressVousAvezDit: json["stressVousAvezDit"],
        leSportJeDiraisPlutt: json["leSportJeDiraisPlutôt"],
        vousAvezDitRgime: json["vousAvezDitRégime"],
        monRegimeActuelEst: json["monRegimeActuelEst"],
        secheresse: json["secheresse"],
        transpiration: json["transpiration"],
        nettoyants: json["nettoyants"],
        deodorantsEn: json["deodorantsEn"],
        jeSensDesPicotementsIrritations:
            json["jeSensDesPicotementsIrritations"],
        mesCheveuxAuNaturel: json["mesCheveuxAuNaturel"],
        mesCheveuxSont1: json["mesCheveuxSont1"],
        mesPointesSont: json["mesPointesSont"],
        mesCheveuxSont2: json["mesCheveuxSont2"],
        mesCheveuxDeviennentGras: json["mesCheveuxDeviennentGras"],
        mesCheveuxDeviennentGrasAuBout: json["mesCheveuxDeviennentGrasAuBout"],
        jeMeLaveLesCheveux: json["jeMeLaveLesCheveux"],
        meDemange: json["meDemange"],
        mesCheveuxSontDenouable: json["mesCheveuxSontDenouable"],
        monCuirChevelu: json["monCuirChevelu"],
        laLongueurDeVosCheveux: json["laLongueurDeVosCheveux"],
        uneRoutineDeCoiffage: json["uneRoutineDeCoiffage"],
        ageBotreBebe: json["ageBotreBebe"],
        auToucherLaPeauDeVotreBebeEst: json["auToucherLaPeauDeVotreBebeEst"],
        sesPetitsSoucisDePeauAuQuotidien:
            json["sesPetitsSoucisDePeauAuQuotidien"],
        irritationDemangeaisons: json["irritationDemangeaisons"],
        rougeurs: json["rougeurs"],
        laPeauDeVotreAngereagit: json["laPeauDeVotreAngereagit"],
        enCettePeriodeVotreBebeEstExpose:
            json["enCettePeriodeVotreBebeEstExpose"],
        votreBebeADesTroublesDuSommeil: json["votreBebeADesTroublesDuSommeil"],
        laitVotreBebe: json["laitVotreBebe"],
        jaiDesPellicules: json["jaiDesPellicules"],
        alaMaison: json["alaMaison"],
        jaiDesIrritationsSuiteAlUtilisationDes:
            json["jaiDesIrritationsSuiteALUtilisationDes"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "typePeau": typePeau,
        "photoType": photoType,
        "etat": etat,
        "effet": effet,
        "mesBesoins": mesBesoins,
        "jePrefereUtiliserDes": jePrefereUtiliserDes,
        "consommationAlcool": consommationAlcool,
        "leSoleilEtMoi": leSoleilEtMoi,
        "auToucherMaPeauEst": auToucherMaPeauEst,
        "maPreoccupationDuMoment": maPreoccupationDuMoment,
        "jeSuisGenre": jeSuisGenre,
        "age": age,
        "monTeintEst": monTeintEst,
        "maPeauBrille": maPeauBrille,
        "mesPoresSont": mesPoresSont,
        "maPeauTiraille": maPeauTiraille,
        "maPeauReagit": maPeauReagit,
        "jeSuisPlutot": jeSuisPlutot,
        "leTabacUneHistoire": leTabacUneHistoire,
        "jeSuisEnceinte": jeSuisEnceinte,
        "jeVis": jeVis,
        "maJourneeTypique": maJourneeTypique,
        "maConsommationDEau": maConsommationDEau,
        "reduireLaPigmentation": reduireLaPigmentation,
        "traiterLesBoutons": traiterLesBoutons,
        "soignierLeContourDesYeux": soignierLeContourDesYeux,
        "auToucherDeSoleil": auToucherDeSoleil,
        "monVentreGargouille": monVentreGargouille,
        "jeSuisBarbe": jeSuisBarbe,
        "pourMeRaserLaBarbeJeSuisPlutot": pourMeRaserLaBarbeJeSuisPlutot,
        "stressVousAvezDit": stressVousAvezDit,
        "leSportJeDiraisPlutôt": leSportJeDiraisPlutt,
        "vousAvezDitRégime": vousAvezDitRgime,
        "monRegimeActuelEst": monRegimeActuelEst,
        "secheresse": secheresse,
        "transpiration": transpiration,
        "nettoyants": nettoyants,
        "deodorantsEn": deodorantsEn,
        "jeSensDesPicotementsIrritations": jeSensDesPicotementsIrritations,
        "mesCheveuxAuNaturel": mesCheveuxAuNaturel,
        "mesCheveuxSont1": mesCheveuxSont1,
        "mesPointesSont": mesPointesSont,
        "mesCheveuxSont2": mesCheveuxSont2,
        "mesCheveuxDeviennentGras": mesCheveuxDeviennentGras,
        "mesCheveuxDeviennentGrasAuBout": mesCheveuxDeviennentGrasAuBout,
        "jeMeLaveLesCheveux": jeMeLaveLesCheveux,
        "meDemange": meDemange,
        "mesCheveuxSontDenouable": mesCheveuxSontDenouable,
        "monCuirChevelu": monCuirChevelu,
        "laLongueurDeVosCheveux": laLongueurDeVosCheveux,
        "uneRoutineDeCoiffage": uneRoutineDeCoiffage,
        "ageBotreBebe": ageBotreBebe,
        "auToucherLaPeauDeVotreBebeEst": auToucherLaPeauDeVotreBebeEst,
        "sesPetitsSoucisDePeauAuQuotidien": sesPetitsSoucisDePeauAuQuotidien,
        "irritationDemangeaisons": irritationDemangeaisons,
        "rougeurs": rougeurs,
        "laPeauDeVotreAngereagit": laPeauDeVotreAngereagit,
        "enCettePeriodeVotreBebeEstExpose": enCettePeriodeVotreBebeEstExpose,
        "votreBebeADesTroublesDuSommeil": votreBebeADesTroublesDuSommeil,
        "laitVotreBebe": laitVotreBebe,
        "jaiDesPellicules": jaiDesPellicules,
        "alaMaison": alaMaison,
        "jaiDesIrritationsSuiteALUtilisationDes":
            jaiDesIrritationsSuiteAlUtilisationDes,
      };
}
