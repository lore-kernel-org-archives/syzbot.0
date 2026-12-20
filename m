Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797810525;
	b=Bg0sXxOcSqntNYZg7bSc5/tb0wdDOzOUXj8OJdM13BF/v97vDyYbO/E8L6nJaBSeVpbf
	 20LYkvouS1jnUkdhHb6L69boF10tRDauis/7IVPzOHbGE7yZB+Y7dJuC5bz/W8lyn5N9X
	 Lh3snD5WGd8ZjecmPs3m9qq/OWt0ZADx4cb482fQb7VMPjzXD48j+OysVva87s2Ma/VMc
	 iLQ+tYk1JJ4UXPDqHV/Vmx113Wo7YIHsQIBeC04UybKbNlsKa44+uY2sIOon0xBbuhOKr
	 gAHaDucE2S4FvlCXb3eWZKXcDpgVksBrDyOwx+I5EMqViHDnOQgxLM+tKdZFD6DdYZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797810525;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 MIME-Version:X-Received:Date:X-Google-Appengine-App-Id:
	 X-Google-Appengine-App-Id-Alias:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=gAamZgeIVrxmAXLZQS9F8XP4OSbTmMI7mKCuSHBEJPA=;
	b=edFIyZ9QJ12/bSJqYKCQ+A4eTxAxMml6Ra7Uqt820byoHlKfA1zqrKDWYV0c0yFihmXL
	 1HWSkZH5keaivy6mQuQLHygB2cOMaVLygfmis9QKdHtHOXxyUnbmWQSqJalkocPnkWUsN
	 C9ycTiSmcrVW3/3glinBSr1uMgMy57cJTlDjTOO3IvA0A4f4TvjoPy/EZ6z81TsK9rBMX
	 Xb/6xz5QZwf082bxVB7mm98lh+aDt5+hdYdjak4C32U7fPynCZsCxAjHrzXuDISrxP2mH
	 gfReGMqIAIw7/a96mE6+VySHFs7TrERd0NcdExXK7S116dXXImYEoHysNnSt49SapWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.210.71
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CF42606A31A
	for <syzbot@lists.linux.dev>; Sun, 20 Dec 2026 23:48:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CF42606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-862b2e1885cso5361060a34.3
        for <syzbot@lists.linux.dev>; Sun, 20 Dec 2026 15:48:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797810524; x=1798415324;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:date:mime-version:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gAamZgeIVrxmAXLZQS9F8XP4OSbTmMI7mKCuSHBEJPA=;
        b=j1P214H7TCLY5kiM+zj4M8aUDRQmOI07snuikntlhBCXZEsIZK78pStF/E6iN7wR32
         clpzhYQfozP97RnYAVAJvELzQ8NM1BJwIud8+t6tARXim+L5Y4XayonXJPZ0IaUCZNyN
         KJKxjZxN0SpDnQIKTHi/QecsnNBvZ0vMxW09IwI9Ff+cRf9iDMf1RLG167HPUysByANu
         FlpOOR13E6qx0sQZ+5nuLF4nmWsE8ga+T0LRjpO/24Oo51Bpmi5I/t7/+GqX5CMOc54n
         38JZ/8BLd7TKX+HBU4rBH4liPDhyiN//8uaH9ptRGwRwhyf2KR9/QYdA35eP9X9p752D
         gMnw==
X-Gm-Message-State: AB4q+uHPZfBnhHDkeJ2ph60SHETjbQqENbxA5ooDAzc7EQXi1aUaSBl9
	XraUrIdl4XkJ0mqMTSiy2/8fXZruvP6cJ8OMT9LmVIEn67o1icFmrAG+32kA18b6GEX+pETDdTR
	44gVPcwO4Z4l9gWPNPZKq5in0pBX12ZhPNYNBTYo+t8jfV0XquBXmpKhPwQ0=
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:130d:b0:582:4d0a:2538 with SMTP id
 5614622812f47-5856d2477admr4663506b6e.37.1797810524139; Sun, 20 Dec 2026
 15:48:44 -0800 (PST)
Date: Sun, 20 Dec 2026 15:48:44 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b28695c.5704dc2f.1201c0.000e.GAE@google.com>
Subject: [moderation/CI] Re: net: dsa: realtek: add support for RTL9607C switch
From: syzbot ci <syzbot+cidda0a3eada51f733@syzkaller.appspotmail.com>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

syzbot ci has tested the following series

[v2] net: dsa: realtek: add support for RTL9607C switch
https://lore.kernel.org/all/20261213174812.54542-1-adilov@disroot.org
* [RFC PATCH v2 net-next 1/6] net: dsa: tag_rtl8_4: add support for RTL9607=
C tag variant
* [RFC PATCH v2 net-next 2/6] net: dsa: realtek: add new mmio interface for=
 drivers
* [RFC PATCH v2 net-next 3/6] dt-bindings: net: dsa: realtek: add new rtl96=
07c switch compatible
* [RFC PATCH v2 net-next 4/6] net: dsa: realtek: add support for RTL9607C s=
witch
* [RFC PATCH v2 net-next 5/6] net: phy: realtek: use mdio.addr instead of 0=
 in rtlgen_read/write_vend2
* [RFC PATCH v2 net-next 6/6] net: phy: realtek: add support for RTL9607C i=
nternal PHYs

and found the following issue:
kernel build error

Full report is available here:
https://ci.syzbot.org/series/c137303a-cc56-411c-90d9-4e410921164e

***

kernel build error

tree:      net-next
URL:       https://kernel.googlesource.com/pub/scm/linux/kernel/git/netdev/=
net-next.git
base:      08e870ac6066dad19bf644aba63d5c8660f02212
arch:      amd64
compiler:  Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
config:    https://ci.syzbot.org/builds/c4aeff69-ab3f-447f-a860-ad3212b564c=
4/config

drivers/net/phy/realtek/realtek_main.c:2636:50: error: too few arguments to=
 function call, expected 2, have 1
drivers/net/phy/realtek/realtek_main.c:2814:1: error: expected identifier o=
r '('

***

If these findings have caused you to resend the series or submit a
separate fix, please add the following tag to your commit message:
  Tested-by: syzbot@syzkaller.appspotmail.com

---
This report is generated by a bot. It may contain errors.
syzbot ci engineers can be reached at syzkaller@googlegroups.com.

The email will later be sent to:
[adilov@disroot.org alvin.sipraga@analog.com andrew@lunn.ch conor@kernel.or=
g davem@davemloft.net devicetree@vger.kernel.org edumazet@kernel.org hkallw=
eit1@gmail.com horms@kernel.org krzk@kernel.org kuba@kernel.org linusw@kern=
el.org linux-kernel@vger.kernel.org linux@armlinux.org.uk luizluca@gmail.co=
m netdev@vger.kernel.org olteanv@gmail.com pabeni@redhat.com robh@kernel.or=
g willemb@google.com zectaiga@gmail.com]

If the report looks fine to you, reply with:
#syz upstream

If the report is a false positive, reply with
#syz invalid

