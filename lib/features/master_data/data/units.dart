/// The units the backend accepts, as it spells them. They are standard trade
/// abbreviations, shown as they are in both languages.
const productUnits = [
  'PCS',
  'PAIR',
  'DOZEN',
  'G',
  'KG',
  'QUINTAL',
  'TONNE',
  'ML',
  'L',
  'M',
  'BOX',
  'CARTON',
  'PACK',
  'BAG',
  'BUNDLE',
  'ROLL',
  'BOTTLE',
  'CAN',
  'SET',
];

/// Product statuses.
const productActive = 'ACTIVE';
const productInactive = 'INACTIVE';

/// SKU: 1–64 of letters, digits and `._/-`, starting with a letter or digit.
final skuPattern = RegExp(r'^[A-Za-z0-9][A-Za-z0-9._/-]{0,63}$');

/// Customer username: 3–40 of letters, digits and `._-`, starting with a
/// letter or digit (stored lower-case by the backend).
final usernamePattern = RegExp(r'^[A-Za-z0-9][A-Za-z0-9._-]{2,39}$');

/// Customer phone: 6–20 digits with an optional leading `+`, spaces or `-`.
final phonePattern = RegExp(r'^\+?[0-9][0-9 -]{5,19}$');
