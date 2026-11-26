import 'package:bulmaca_motoru/bulmaca_motoru.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:oyun_pim_cekme/oyun_pim_cekme.dart';
import 'package:studio_core/core/level_plan.dart';

void main() {
  test('33 dilde ad ve anlatım', () {
    expect(pimCekmeConfig.title.length, 33);
    expect(pimCekmeConfig.tagline.length, 33);
    for (final s in pimCekmeConfig.tutorial) {
      expect(s.text.length, 33);
    }
    expect(pimCekmeRules.levelCount, 100000);
  });

  test('bölümler üretilir, doğrulanır ve kaydedilip geri yüklenir', () {
    final planner = LevelPlanner(gameId: pimCekmeId, optionalMechanics: const []);
    for (final lv in [1, 77, 1500, 33333, 99999]) {
      final gl = pimCekmeRules.build(planner.spec(lv));
      expect(gl.validation.ok, isTrue, reason: 'bölüm $lv');
      expect(FLevel.fromJson(gl.puzzle.toJson()).toJson().toString(), gl.puzzle.toJson().toString());
      expect(pimCekmeRules.logic.check(gl.puzzle), isNull);
    }
  });
}
