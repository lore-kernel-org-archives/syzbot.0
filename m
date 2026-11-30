Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796007593;
	b=kZgtddzs5eOPubwRI/C4E8hS8WSFv42STs+Me5Ht27nBQmdTl7R86PCV7kPzs/bVm/DB
	 H+kqlBjVqdFVB6tVWqcWv+5M/61IMJL29Zp2t9iLSXfuvsGqbZTYqN9VaWUO8Ya2nqIac
	 YWS9v7wi+TJWSB4DmtiinzXpuYCl+ea707n/8/LONY0WEK8r7LlKVz1Kw+75yOYgIASUv
	 ZQsufb3nly4jxsQ6Yio/VnXXApS8H7MlUa/D1XmnPPnE8WmBI+g7/9sVtUmS7TzEv1KM7
	 sfl6PkpoQIBefQ8DvI0bGixGMTUnXrR4cdw2yY/apJzbldnI2X5EQFEzocoPh7dCZwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796007593;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 MIME-Version:X-Received:Date:X-Google-Appengine-App-Id:
	 X-Google-Appengine-App-Id-Alias:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=jo1K0mfzH4on4K7ogvLXg9xoWAwa3BhuWfcrcOh8e7Q=;
	b=bcx/JRYQBZq/uWuN0dfqIlagD4jBT83UM1QGcU2Dmoc17ExqqoJQAVGSLJw+s1KfCj6N
	 GMuYvj6S3IIEF9yJjEaRBXjZmWxo1USqEkRJFsAznubnRgFoIXmBgn0ZBMPtgsHr0RD5L
	 h7o5mMPhf+ZZZLTFhbuDAPEo2LOX17DfdXxPzbGvJsNCCrw9bJ2Zy5s5ZBoRTgjTU9Tf8
	 reld2FnbPWDODyh81Z2LymCuHhZTztogWbjOpXGOLa6IQIXb1c85jCUF42ZF5MCPqImBg
	 1lFoQtpz7YiTIayvy+3DJsI5D0DPLcQdg7Yv+csa6OLz85EMm+VCYrRxPXSMRX9Vj2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFF67606A31D
	for <syzbot@lists.linux.dev>; Mon, 30 Nov 2026 02:59:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFF67606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-574ae6cc614so8633531b6e.1
        for <syzbot@lists.linux.dev>; Sun, 29 Nov 2026 18:59:52 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796007591; x=1796612391;
        h=content-type:cc:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jo1K0mfzH4on4K7ogvLXg9xoWAwa3BhuWfcrcOh8e7Q=;
        b=vLADhG4zfYAgVj3b3qGDhX1b8smylooVakAD32aoP8WPuOkXPQCsbYyWSwQEsWV0Rd
         hnjSxADs+7abnHpkLHXjmqIPUVQh5NEgK/RomKiQyWH1zBA9uEBih1+Mi63l0zf8VJMg
         +I92TPfGy8zne4OrfbAblzvj6ecNvn9BZZENu7sq1rTHCAXU1g5QxNT7PHNmXardvDZ1
         0u1xmJz0IInP+1/NL6jwax9qpfCUsMPUaS/n92+ckj3w41VXEyqGBkKhtuaun/T2PiZj
         9JvSvoeyFH+U0sgdEmRxgIrm5xdDuuykOnMrX+1eC4PXP+TG3X8qRNOK4zumS1XWMfyD
         0Gyg==
X-Gm-Message-State: APuU4Z9s7D2SNTxZ4c3tkyKJyGGWd8zvsOknnL2jceA3t1bksK8iFDFh
	iwka9B4FbSHGAEgeuV8cHtt0Od7zkZXSLDAL13W2Y9lfVmpw3mjmR4+Y3Rw2ROOSgn/PjADgBLa
	2Yrj5P2eLuW/I7qW97BOi2nhoGCWDk78hHA5i6hOXce7+xbdgO7dHLnC3+xo=
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:6508:b0:4ea:935e:43d6 with SMTP id
 5614622812f47-5797e191dd4mr23870513b6e.45.1796007591327; Sun, 29 Nov 2026
 18:59:51 -0800 (PST)
Date: Sun, 29 Nov 2026 18:59:51 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b0ce6a7.8ccee5ca.1045fd.02b8.GAE@google.com>
Subject: [moderation/CI] Re: exfat: add EXFAT_IOC_COMBINE to append a file's
 clusters to another
From: syzbot ci <syzbot+ci9d2347f7b0e1af88@syzkaller.appspotmail.com>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

syzbot ci has tested the following series

[v5] exfat: add EXFAT_IOC_COMBINE to append a file's clusters to another
https://lore.kernel.org/all/20261124202455.817408-1-shaopei_1012@163.com
* [PATCH v5] exfat: add EXFAT_IOC_COMBINE to append a file's clusters to another

and found the following issue:
kernel build error

Full report is available here:
https://ci.syzbot.org/series/2d326846-84c8-4955-8760-3c191daf6917

***

kernel build error

tree:      linux-next
URL:       https://kernel.googlesource.com/pub/scm/linux/kernel/git/next/linux-next
base:      36edb65f309977762fc001c17dcab748bad4b7c1
arch:      amd64
compiler:  Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
config:    https://ci.syzbot.org/builds/5c1ec987-8943-45d0-8c70-089732e48743/config

fs/exfat/file.c:832:8: error: call to undeclared function 'exfat_emergency_state'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
fs/exfat/file.c:1144:14: error: call to undeclared function 'exfat_emergency_state'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
fs/exfat/file.c:1309:8: error: call to undeclared function 'exfat_emergency_state'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]

***

If these findings have caused you to resend the series or submit a
separate fix, please add the following tag to your commit message:
  Tested-by: syzbot@syzkaller.appspotmail.com

---
This report is generated by a bot. It may contain errors.
syzbot ci engineers can be reached at syzkaller@googlegroups.com.

The email will later be sent to:
[exfat@lists.linux.dev linkinjeon@kernel.org linux-api@vger.kernel.org linux-doc@vger.kernel.org linux-fsdevel@vger.kernel.org linux-kernel@vger.kernel.org shaopei_1012@163.com sj1557.seo@samsung.com willy@infradead.org yuezhang.mo@sony.com]

If the report looks fine to you, reply with:
#syz upstream

If the report is a false positive, reply with
#syz invalid

