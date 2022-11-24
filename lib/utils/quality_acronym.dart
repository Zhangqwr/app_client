/*
类别缩写
qialityText 类型 StatTrak™、★ StatTrak™、纪念品、Souvenir、★
*/

String showQialityAcronym(String? qialityText) {
  if (qialityText == null) {
    return '';
  }

  String qualityStrAcronym = '';

  if (qialityText == 'StatTrak™') {
    qualityStrAcronym = 'ST™';
  } else if (qialityText == '★ StatTrak™') {
    qualityStrAcronym = '★ ST™';
  } else if (qialityText == '纪念品' || qialityText == 'Souvenir') {
    qualityStrAcronym = 'Svn';
  } else if (qialityText == '★') {
    qualityStrAcronym = '★';
  }
  return qualityStrAcronym;
}
