DIR=$(pwd)'/lib/l10n'

curl -k https://testapi.cs2go.com/api/config/dict?language=zh > "$DIR"/intl_zh.arb
curl -k https://testapi.cs2go.com/api/config/dict?language=thai > "$DIR"/intl_th.arb
curl -k https://testapi.cs2go.com/api/config/dict?language=en > "$DIR"/intl_en.arb