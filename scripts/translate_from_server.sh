DIR=$(pwd)'/lib/l10n'

curl http://durian.test.vs-n.cn/api/config/dict?language=zh > "$DIR"/intl_zh.arb
curl http://durian.test.vs-n.cn/api/config/dict?language=thai > "$DIR"/intl_th.arb
curl http://durian.test.vs-n.cn/api/config/dict?language=en > "$DIR"/intl_en.arb