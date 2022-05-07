import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/extensions/string.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/models/config_store.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/utils/calculator.dart';
import 'package:cs2go_app/utils/payment_utils.dart';
import 'package:cs2go_app/widgets/text_field/price_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

typedef WithdrawFormValueChanged = Function(
    double amount, double fee, String account);

/// 提现表单
class WithdrawForm extends StatefulWidget {
  const WithdrawForm({Key? key, required this.onChanged}) : super(key: key);

  final WithdrawFormValueChanged onChanged;

  @override
  State<WithdrawForm> createState() => _WithdrawFormState();
}

class _WithdrawFormState extends State<WithdrawForm> {
  final TextEditingController _amountController = TextEditingController();
  final TextEditingController _accountController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _amountController.addListener(() {
      setState(() {});
    });
    _accountController.addListener(() {
      widget.onChanged(
        _amountController.text.trimCurrencySymbol().toDoubleOr(0),
        Calculator.calcWithdrawFee(
                _amountController.text.trimCurrencySymbol().toDoubleOr(0))
            .doubleValue,
        _accountController.text,
      );
    });
  }

  @override
  void dispose() {
    _amountController.dispose();
    _accountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final user = context.read<UserModel>();
    return Column(
      children: [
        WithdrawFormItem(
          left: WithdrawFormItemTitle(
            S.current.withdrawAmount,
          ),
          right: Row(
            children:[
              Flexible(
                flex: 6,
                fit: FlexFit.tight,
                child:PriceTextField(
                min: ConfigStore.instance.withdrawMinAmount.toStringAsFixed(0),
                max: ConfigStore.instance.withdrawMaxAmount.toStringAsFixed(0),
                editingController: _amountController,
                builder: (
                  BuildContext context,
                  TextEditingController? editingController,
                  TextInputType keyboardType,
                  List<TextInputFormatter> inputFormatters,
                  FocusNode focusNode,
                ) {
                  return TextField(
                    controller: editingController,
                    inputFormatters: inputFormatters,
                    focusNode: focusNode,
                    keyboardType: const TextInputType.numberWithOptions(
                        signed: false, decimal: false),
                    style: const TextStyle(
                      color: Colors.black,
                      fontSize: 15,
                    ),
                    decoration: InputDecoration(
                      hintText: S.current.maxWithdraw + user.cashBalance.toString().insertSymbolAtStart(),
                      hintMaxLines: 1,
                      border: InputBorder.none,
                    ),
                  );
                }
                )
              ),
              Flexible(
                child: SelectableText(S.current.all,style: const TextStyle(color: AppColors.primaryYellow),
                  onTap: (){
                    _amountController.text = user.cashBalance;
                  },
                ),
                flex: 2,
                fit: FlexFit.tight,
              ),
            ]
          )
        ),
        WithdrawFormItem(
          left: WithdrawFormItemTitle(
            S.current.withdrawIncomeAccount,
          ),
          right:
            Row(
                children:[
                  Flexible(
                    child: SelectableText(
                      S.current.pleaseAdd+S.current.withdrawIncomeAccount,
                      style: const TextStyle(
                        color: AppColors.textGrey,
                        fontSize: 15,
                      ),
                      onTap: (){
                        openBankCardSelectView(context: context, onPay: (int index) async {
                          ///
                        });
                      },
                    ),
                    flex: 5,
                    fit: FlexFit.tight,
                  ),
                  Flexible(
                    child: IconFont(
                        IconNames.icon_details,
                        color: '#424242',
                        size: 12,
                      ),
                    flex: 1,
                    fit: FlexFit.tight,
                  ),
                ])
        ),
      ],
    );
  }
}

/// 表单条目
class WithdrawFormItem extends StatelessWidget {
  const WithdrawFormItem({
    Key? key,
    required this.left,
    required this.right,
    this.enableDivider = true,
  }) : super(key: key);

  final Widget left;
  final Widget right;
  final bool enableDivider;

  @override
  Widget build(BuildContext context) {
    final child = SizedBox(
      height: 60,
      child: Row(
        children: [
          Flexible(
            child: left,
            flex: 1,
            fit: FlexFit.tight,
          ),
          Flexible(
            child: right,
            flex: 3,
            fit: FlexFit.tight,
          ),
        ],
      ),
    );
    if (enableDivider) {
      return Column(
        children: [
          child,
          const Divider(
            height: 1,
          )
        ],
      );
    }
    return child;
  }
}

class WithdrawFormItemTitle extends StatelessWidget {
  const WithdrawFormItemTitle(
    this.title, {
    Key? key,
  }) : super(key: key);

  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 14,
        color: AppColors.color333,
      ),
    );
  }
}
