# Tun2SocksKit_catalystAdded

Redesigned for work with Mac Catalyst.
Contains a modified build-apple.sh.

#--------------------------------------------------

This repository is a local fork/edition of Tun2SocksKit prepared to use a local `HevSocks5Tunnel.xcframework` and to be published as my own GitHub repository.
Original: https://github.com/EbrahimTahernejad/Tun2SocksKit

⚠️ Please verify hev2Socks repository if you intend to distribute binary artifacts.

#--------------------------------------------------

### 重要变更

> `2.4.0` 支持maccatalyst（arm64、x86_64）by [@hossinasaadi](https://github.com/hossinasaadi)

> `2.2.1` 支持macOS（arm64、x86_64）

> ~~`2.2.0` 支持macOS（arm64、x86_64）~~

> `2.1.16` 支持iPhone模拟器，[hev-socks5-tunnel-iphonesimulator](https://github.com/daemooon/hev-socks5-tunnel-iphonesimulator)实现

> ~~`2.1.10` 支持arm64的模拟器~~

> `2.0.1` 使用[hev-socks5-tunnel](https://github.com/heiher/hev-socks5-tunnel)替换[leaf](https://github.com/eycorsican/leaf)实现


### 使用
```swift
import Tun2SocksKit

Socks5Tunnel.run(withFileDescriptor: 4, configFilePath: localConfigFileURL.path(percentEncoded: false))
```

### 配置文件（详见[hev-socks5-tunnel](https://github.com/heiher/hev-socks5-tunnel)）
```yml
tunnel:
  mtu: 9000

socks5:
  port: 7890
  address: ::1
  udp: 'udp'

misc:
  task-stack-size: 20480
  connect-timeout: 5000
  read-write-timeout: 60000
  log-file: stderr
  log-level: debug
  limit-nofile: 65535
```






