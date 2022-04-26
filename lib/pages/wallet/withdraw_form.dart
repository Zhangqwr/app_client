import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/extensions/string.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/models/config_store.dart';
import 'package:cs2go_app/utils/calculator.dart';
import 'package:cs2go_app/widgets/text_field/price_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../models/view_model/user_model.dart';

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
    var user = Provider.of<UserModel>(context);
    return Column(
      children: [
        WithdrawFormItem(
          left: WithdrawFormItemTitle(
            S.current.withdrawAmount,
          ),
          right: PriceTextField(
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
                  hintText: S.current.pleaseInputWithdrawAmount,
                  hintMaxLines: 1,
                  border: InputBorder.none,
                ),
              );
            },
          ),
        ),
        WithdrawFormItem(
          left: WithdrawFormItemTitle(
            S.current.withdrawIncomeAccount,
          ),
          right: TextField(
            controller: _accountController,
            style: const TextStyle(
              color: Colors.black,
              fontSize: 15,
            ),
            decoration: const InputDecoration(
              hintText: '请输入本人支付宝账号',
              hintMaxLines: 1,
              border: InputBorder.none,
            ),
          ),
        ),
        WithdrawFormItem(
          enableDivider: false,
          left: WithdrawFormItemTitle(
            S.current.serviceFee,
          ),
          right: Text(
              Calculator.calcWithdrawFee(
                      _amountController.text.trimCurrencySymbol().toDoubleOr(0))
                  .stringValue
                  .insertSymbolAtStart('', user.currency() ),
              style: const TextStyle(color: AppColors.primaryYellow)),
        )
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
