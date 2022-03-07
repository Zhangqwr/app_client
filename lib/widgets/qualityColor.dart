// 判断品质类别
// 接受参数 appId 、rarity
String quantityColor(int appId, String rarity) {
  Map<int, Map<String, String>> mappers = {
    730: {
      '消费级': '#B0C3D9',
      '军规级': '#4B69FF',
      '工业级': '#5E98D9',
      '受限': '#8847FF',
      '保密': '#D32CE6',
      '隐秘': '#EB4B4B',
      '普通级': '#B0C3D9',
      '高级': '#4B69FF',
      '非凡': '#EB4B4B',
      '奇异': '#D32CE6',
      '卓越': '#8847FF',
      '违禁': '#E4AE39',
      '探员:高级': '#4B69FF',
      '探员:卓越': '#4B69FF',
      '探员:非凡': '#4B69FF',
      '探员:大师': '#4B69FF',
    },
    570: {
      '标准': '#D2D2D2',
      '铭刻': '#CF6A32',
      '吉祥': '#32CD32',
      '英雄传世': '#8650AC',
      '纯正': '#4D7455',
      '亲笔签名': '#ADE55C',
      '冻人': '#4682B4',
      '凶煞': '#8650AC',
      '基础': '#B2B2B2',
      '冥灵': '#A52A2A',
      '融合': '#8847FF',
      '独特': '#8650AC',
      '尊享': '#CCCCCC',
      '上古': '#476291',
      '绝版': '#FFFFFF',
      '传奇': '#8650AC',
    }
  };
  // return mappers[appId]?[appId == 730 ? rarity : quality];
  return mappers[appId]?[rarity] ?? '#000000';
}
