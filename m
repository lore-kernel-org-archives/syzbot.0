Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798264335;
	b=LdOBDXCHcSCfOxEvAQe9mE4SEWtfgPxqwlszpyb7t4o+7Or/Qjri/47sH6obXjyDd1D5
	 hAJuHMFWBmYj/P9RXH7O4x7qD/BP1UNoiKH0D6vJ/FaKcKn8/jc8jflaGh4OGQzttRk4a
	 Zj8CckUPf9B1YF3vSFgaFl237k3gOTr4/W72TBZOtomaCYx5DxY65xH2QvZI6WXMuv9EK
	 KBL+NXn6c8vRv9ijcwqZar775X3Y48vs++cJXkuNfeFuuy02D8TSCbv1OQfViJbBlveqk
	 dp91AKUOGCkNzMNSHhjPIqfH4iP2WHDa71mXZtW42NOhzpbM/8S2lTvxNbdVeSVH2bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798264335;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 MIME-Version:X-Received:Date:X-Google-Appengine-App-Id:
	 X-Google-Appengine-App-Id-Alias:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=JDmeROJTVHdKxqJNSvEAZStYpYa+PcUEo0atMy764jI=;
	b=Hl4CcDzDczgTNbWpw5LeLlMxUzIqiWFd9dYRI6ZgTkbPa9fs5ZstOt6916II8gDU2U9X
	 4dlD+m/Nd6ejq5g8YTK+7px3spVcmP5/8YZArHqVg9XgtTA8y2TmM5WAYBc4We50y6UXM
	 8jH4m1OmbgJPo3q7+4q0KgOuVj05E+jrlqOEP8cqPRjJPFHjCelkL8N9u8JyR/powfzFt
	 9v5+49u444T2wlyY+a2OIFtHqg2XukeN65uddHdrSIwfJsTJxQyC2xkpXKRA73KrWJTQI
	 p72AOWFmw225dl7XrJG3OFaNWRjoPYkSMm3nMo//YJT89s6LTej/1RNCJ1UhdHL3kFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38B1C606A31A
	for <syzbot@lists.linux.dev>; Sat, 26 Dec 2026 05:52:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38B1C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-4c55ba309c2so4480510b6e.1
        for <syzbot@lists.linux.dev>; Fri, 25 Dec 2026 21:52:14 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798264334; x=1798869134;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:date:mime-version:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JDmeROJTVHdKxqJNSvEAZStYpYa+PcUEo0atMy764jI=;
        b=Swe1cBufBR0RO6IpPSjRZNa4n9GKHBokWftit1DgvpNmNaEo1Cak5iB1l8kAAri7Ux
         1Y23VZpoIeYJZaBDzTF6nsA5M4XsyD3e7/gmDd5zI9OjzOs3r53pBZ5WZjZBPUK1HgjJ
         MMvJO9ofTDMN2AfmqTawEzVeCMHNB/Hh157Zt8Ln9p+sYr5511uWLkW8lPxPrmeU954b
         XGLfXotqZWnrLJEY6rgVQlm6FXmM1RBmV8stSD/MocPOvblqPS/Yy4QaUNjGD94QUK6Z
         s3FXDXEl/qDd1Knol8oHXmPu4T4hEEnXQTa+4R1cnGpDSPq8YJu0jFt4lXlGILVpTPOj
         ifrA==
X-Gm-Message-State: AB4q+uHxjumr7IZ/BnnVBfB41f6Xof2+q3oa4s9O5RJpzE1fe71WJZG5
	YIeU4kkdQWuwSFnvOZGpWL8bAnQ5tpnH0lJ4dgZ47sw63UU8nvPf8oE94z027EWnvEADXPCJLPy
	PmjKi65B/VDdz86WP2S0Vf7qfcsWpaYplBoc2iTGw3y486qRMUXoP8UiiB10=
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6809:22d3:20b0:58b:eb53:cb79 with SMTP id
 5614622812f47-58beb53d310mr4622385b6e.66.1798264334211; Fri, 25 Dec 2026
 21:52:14 -0800 (PST)
Date: Fri, 25 Dec 2026 21:52:14 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b2f560e.80a2ead0.1ca5a7.0014.GAE@google.com>
Subject: [moderation/CI] Re: pull-request: can-next 2026-12-18
From: syzbot ci <syzbot+ci2301fd540c6a42b7@syzkaller.appspotmail.com>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

syzbot ci has tested the following series

[v1] pull-request: can-next 2026-12-18
https://lore.kernel.org/all/20261218111320.787409-1-mkl@pengutronix.de
* [PATCH net-next 1/8] can: bittiming: register_candev(): reject unusable b=
it-timing constants
* [PATCH net-next 2/8] can: bittiming: can_calc_bittiming(): fix potential =
divide-by-zero
* [PATCH net-next 3/8] can: bittiming: can_fixup_bittiming(): reject too hi=
gh values for prop-seg/phase-seg1
* [PATCH net-next 4/8] can: j1939: convert to getsockopt_iter
* [PATCH net-next 5/8] can: isotp: convert to getsockopt_iter
* [PATCH net-next 6/8] can: bcm: Document cyclic transmission failures
* [PATCH net-next 7/8] can: bcm: add TX_TIMER_FORWARD for phase stable cycl=
ic transmissions
* [PATCH net-next 8/8] can: gw: avoid losing statistics updates on concurre=
nt receive

and found the following issue:
kernel build error

Full report is available here:
https://ci.syzbot.org/series/d892b028-43ca-46f0-b1d6-009dd20b28c8

***

kernel build error

tree:      axboe
URL:       https://kernel.googlesource.com/pub/scm/linux/kernel/git/axboe/l=
inux.git
base:      d3b2e59b37b1d0ac7523f8af27388cd013f86b6a
arch:      amd64
compiler:  Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
config:    https://ci.syzbot.org/builds/684b17d6-88a6-4567-a8aa-f37b8ecd752=
b/config

net/can/isotp.c:1991:19: error: passing 'union (unnamed at net/can/isotp.c:=
1932:2)' to parameter of incompatible type 'const void *'

***

If these findings have caused you to resend the series or submit a
separate fix, please add the following tag to your commit message:
  Tested-by: syzbot@syzkaller.appspotmail.com

---
This report is generated by a bot. It may contain errors.
syzbot ci engineers can be reached at syzkaller@googlegroups.com.

The email will later be sent to:
[25031212351@stu.xidian.edu.cn byu@xidian.edu.cn davem@davemloft.net kernel=
@pengutronix.de kuba@kernel.org leitao@debian.org linux-can@vger.kernel.org=
 mailhol@kernel.org mkl@pengutronix.de netdev@vger.kernel.org o.rempel@peng=
utronix.de raoxu@uniontech.com socketcan@hartkopp.net ssureshmsd7@gmail.com=
 stable@vger.kernel.org wencheng@xidian.edu.cn zhujun2@cmss.chinamobile.com=
]

If the report looks fine to you, reply with:
#syz upstream

If the report is a false positive, reply with
#syz invalid

