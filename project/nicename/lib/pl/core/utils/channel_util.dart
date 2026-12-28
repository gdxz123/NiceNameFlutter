
enum NNChannel { umeng, appleStore, a360, google, huawei, xiaomi, yingyongbao, oppo }
extension ParseToString on NNChannel {
  String toChannelString() {
    return toString().split('.').last;
  }
}

class ChannelUtil {
  NNChannel channel = NNChannel.umeng;
  ChannelUtil._privateConstructor();
  static final ChannelUtil instance = ChannelUtil._privateConstructor();

  static bool isAndroidChannel(NNChannel channel) {
    if (channel == NNChannel.a360
        || channel == NNChannel.google
        || channel == NNChannel.huawei
        || channel == NNChannel.xiaomi
        || channel == NNChannel.yingyongbao
        || channel == NNChannel.oppo) {
      return true;
    }
    return false;
  }
}