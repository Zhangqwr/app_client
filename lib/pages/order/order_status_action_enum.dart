
// 订单涉及到的动作（对应的按钮）
enum OrderStatusActionType {
  none, // 默认，没有动作
  continueToPay, // 继续支付
  sendQuotation, // 发送报价（可以代表购买订单的买家发送索要报价，或者供应订单卖家发送供应报价）
  confirmQuotation, // 确认报价（可以代表购买订单卖家确认报价，或者求购订单买家确认报价）
}