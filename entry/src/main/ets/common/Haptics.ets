import vibrator from '@ohos.vibrator';

/**
 * 轻量触感反馈封装(消费设置页 hapticFeedback 开关)。
 *
 * 仅在开关开启且系统支持振动能力时触发短促预设振动,任何异常或无硬件能力
 * 一律静默降级,不影响主交互链路。
 */
export function triggerLightHaptic(enabled: boolean): void {
  if (!enabled) {
    return;
  }
  try {
    if (!canIUse('SystemCapability.Sensors.MiscDevice')) {
      return;
    }
    vibrator.startVibration(
      { type: 'preset', effectId: 'haptic.effect.soft', count: 1 },
      { usage: 'touch' }
    ).catch(() => {
      // 设备不支持 preset 或权限受限时静默忽略
    });
  } catch (e) {
    // 忽略平台兼容性异常
  }
}
