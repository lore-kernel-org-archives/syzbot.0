Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796250608;
	b=Utw7XWdbipeKfvxyM9CDbsjDzG/GJ9erA8G0llJloT2P0kAKm3w+bPB4ekNSRtrczpQ5
	 o7KXf8rsyZDighDMF6nFll5fRHZcwkxFMU22U+ShQk/WMvT7fnUgVVkc8hD5Sup9PFFRf
	 K9t07NQF+SqJN8LavbaxjN/MmELp5BkFjMAz0XE2gkUEujpA9KZSXCKoReCvOjXXKLx8/
	 mA3372QA1yZgaJkdZDUlaNagsCApXGekJ4G8AlH1TZGkEIKqe5AF5tjP/A/8Cn4WMkJSv
	 z3L8gGAxtB9qyuNoMcXIVFA0/8PXUjS2CFUC0spUD69NRb0cW7B/ZBFroTSNDdgcBAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796250608;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 MIME-Version:X-Received:Date:X-Google-Appengine-App-Id:
	 X-Google-Appengine-App-Id-Alias:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=WHR03bzxlD1HoiksIZX/Wxubi7HFugSR1+j1rISO7Qc=;
	b=Ll/9DHJ128kGcor6ToPtvHR6m/nThVfZbw2Qynr+j9qVd8HvZmYqBKwxSNfdEzkpbD0B
	 5ohFghndsTAAmto2dAGw8LgIgqEAob0w5x02h1Rx3PUxnOGqsBSor4M/al4QpBgAsyWFN
	 naHZ+CKMsX92mwxslT04E/glCAdUj5nP8LaHq7IR1Xk9prR2cpRsy/ibXlbBjzNxojKkW
	 vLFFJVTUcVw67DvILg7jhJwHP88ldNYryXGlTOziPDdH6y4ki71W8cyXjJn+EexnqUTgv
	 6dMF8b4jtqurTHSYd41AGvzwiju7DjRHuUF98rWEOfTULEk55zrvbTOl2Q1sCcL0wTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.160.71
Received: from mail-oa1-f71.google.com (mail-oa1-f71.google.com [209.85.160.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50734606A334
	for <syzbot@lists.linux.dev>; Wed,  2 Dec 2026 22:30:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50734606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oa1-f71.google.com with SMTP id 586e51a60fabf-448d51840c4so8537768fac.1
        for <syzbot@lists.linux.dev>; Wed, 02 Dec 2026 14:30:08 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796250607; x=1796855407;
        h=content-type:cc:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WHR03bzxlD1HoiksIZX/Wxubi7HFugSR1+j1rISO7Qc=;
        b=d8pZp9HhIbHOIJEs1urwmXAtxY8vypczSMB26KMZsNALoxZJwXOwTflSMXonDGM+2L
         ejmMF+x1/mHhMpiUjLXVFCLZzfYPm3NOMYGtUgZR0lLX5AlXG2uZHReo4+DZ5xqr1gTm
         m6kKgdy/NcFMYXUMBoMGVDE0eKR8uPCgr2XVDu8uDK2SJfjSn0fPnuVrOhxqh7OtAFwb
         grT7a7g9UiCUzL19t3WnMxCHbWsmvmroy3g2kH8D/94T4htcFBqoLqS74oOX1p3u/M2c
         Mt8HwgV4gA+UEglhIVP5E6cADYcFv+yn3PF/8vCi0hIRpKkiAWkAW+03VmRkAE8F5r+n
         o8lg==
X-Gm-Message-State: APuU4Z+ELk/T9/yNSl4t+C1TSxLRY+AmqbXvtz5wZtEzfh8hfwVVXi4y
	5MLTPGmrxzLFc/WNH24Kg72bnY46xxNtJ065jsLMNmcIZEE4sSZ2cJXRShSa0vHfvbx9QbGBiFB
	XGaicTBORo3fsMzF+GuQVeWatMMbtHyVlJT66Q6Ac/y2JaoyEjsvavJWrxPE=
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6820:168d:b0:71a:f754:a236 with SMTP id
 006d021491bc7-71bc2452ae6mr9396453eaf.83.1796250607173; Wed, 02 Dec 2026
 14:30:07 -0800 (PST)
Date: Wed, 02 Dec 2026 14:30:07 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b109bef.3ba11d86.1c9c77.0041.GAE@google.com>
Subject: [moderation/CI] Re: exfat: add EXFAT_IOC_COMBINE to append a file's
 clusters to another
From: syzbot ci <syzbot+ci1e436ab394f922e0@syzkaller.appspotmail.com>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

syzbot ci has tested the following series

[v9] exfat: add EXFAT_IOC_COMBINE to append a file's clusters to another
https://lore.kernel.org/all/20261126191955.935845-1-shaopei_1012@163.com
* [PATCH v9] exfat: add EXFAT_IOC_COMBINE to append a file's clusters to another

and found the following issue:
kernel build error

Full report is available here:
https://ci.syzbot.org/series/e08188f3-b13a-4b0a-8cf3-88f887cbb078

***

kernel build error

tree:      linux-next
URL:       https://kernel.googlesource.com/pub/scm/linux/kernel/git/next/linux-next
base:      833f6b288993f9b8f8df7f45dbb001f2e12166ee
arch:      amd64
compiler:  Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
config:    https://ci.syzbot.org/builds/26ca5bdf-66d8-46b1-aeac-df016765fa49/config

fs/exfat/file.c:837:8: error: call to undeclared function 'exfat_emergency_state'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
fs/exfat/file.c:1064:14: error: call to undeclared function 'exfat_emergency_state'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
fs/exfat/file.c:1224:8: error: call to undeclared function 'exfat_emergency_state'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]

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

