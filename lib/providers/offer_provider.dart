import 'package:flutter/material.dart';
import '../models/offer_model.dart';

class OfferProvider with ChangeNotifier {
  List<OfferModel> _offers = [];

  List<OfferModel> get offers => _offers;

  void setOffers(List<OfferModel> offers) {
    _offers = offers;
    notifyListeners();
  }

  void addOffer(OfferModel offer) {
    _offers.add(offer);
    notifyListeners();
  }
}
