Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796281204;
	b=BU8EExJaOIrO1179eAzvuzHDO+qG36jR1AyMjmvYC3sPThRZY0+BCmg0fkQXWNE2+MlQ
	 kSoaMz9eLUxbzyfP/bzAHAlbOKals3cPIGdbi0Bo4i4NmM0+EQg3XY15oqEaGfhE3uL7F
	 X9EI4NYvs6JFt4QC8MBpgvZwzdqIfAkOD2oDV8EQLpqReBjFfeovJQXWwMTdvoLX3Xxdn
	 raHFnP+dMkQEZq3JYTXH68fs8ZVTUKrGDMcbvTugfl6F4udBhgL7Zp3Qu20bskCMDvhU5
	 rlNm7wgtEySdVClZVM+yTyCASm14ddhWRKPgz09j9FEYU6sK7belLY1heb8KujZ62Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796281204;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 MIME-Version:X-Received:Date:In-Reply-To:X-Google-Appengine-App-Id:
	 X-Google-Appengine-App-Id-Alias:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=iRGSCJe75zpcWYp2frS9fFk+TkfUIio2efclXmbSnNg=;
	b=HadDv3J977RjN2AKIOl/dl33owlrYicNnX3OAcJBqIG9CkA27co7oi9zInzQgBUeM6f0
	 oWc58UusqNTWXwCdMZRx4nigXxDSYfGtaZyPmIgP79g0h/D+CJBQeIsVNSzyA3NBVGnh3
	 Vq8c4ZYnEVqulnXaog9r24FxKenNVuSAVrX4d6cG1NfbPiCuqRB44BSD5oHpiAIgV3fsi
	 pSELru3mQ1bFBd8uCL4YZCc1d55AAxZZ4qEIrhf4udZPLE4ZU4Gq9leeSFlHnnIbAkBna
	 tVSO7DupxPLrjoQr6SULjZlXIA5E9iYO2CNLZlMY+rM/k86T6UcPBHOba4I83HIsYQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.210.72
Received: from mail-ot1-f72.google.com (mail-ot1-f72.google.com [209.85.210.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08B2D606A32C
	for <syzbot@lists.linux.dev>; Thu,  3 Dec 2026 07:00:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08B2D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-ot1-f72.google.com with SMTP id 46e09a7af769-851f720d7afso8082356a34.3
        for <syzbot@lists.linux.dev>; Wed, 02 Dec 2026 23:00:03 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796281203; x=1796886003;
        h=content-type:cc:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=iRGSCJe75zpcWYp2frS9fFk+TkfUIio2efclXmbSnNg=;
        b=UU4CnzuhFGtTX4yEvScLRLZqU120+BZFhiLayduETRKGY3s+G/nVeCyKyLDwNv0Gtc
         1el2xL41vFijIRNJItRtXPNK/2IxHVo33NK5Krg6s4pShvGNBjtFEDxKV2qqO1v/ODym
         OqaK/JoBo3aDk26TDeQPlHXIDMupmjcQqCYU3adeRQpYLPPTvaCWhcMF1k+tpEXyQke2
         pM5TBZW2cjBhpczL59isw9c1mORXfUnfkDqh7amTOpZQKMLzYTsGodJ9++H833EuKx0Y
         PaDdwl7cRvFOl8Kysw5lVgTcmpgFnWADc4M5cZ1PUSU8/CNQ3UK+Qrn1eKZEQnE2pUyy
         VMeg==
X-Gm-Message-State: APuU4Z8979QxpIMl9cc27jK9UXV2G1TXifLWqFNHElKl8GJPQ7miQ6HD
	ngRdQBIbrtS970PwF954OJP4V28neANAkjvaYu2lGfa69fjPm6S7I16okV/LH+5RDR1ZaY5xOS/
	ApiaPSwh5+0+sJ6MBES9Bx+jXREQ9BYKUOmq6Pfvs6X1l6KS2rDpgljZcNcU=
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6820:1387:b0:71b:1d8c:af83 with SMTP id
 006d021491bc7-71b39038c51mr34885042eaf.0.1796281203019; Wed, 02 Dec 2026
 23:00:03 -0800 (PST)
Date: Wed, 02 Dec 2026 23:00:03 -0800
In-Reply-To: <20261126190847.3064508-1-heyheyco@gmail.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b111373.3ba11d86.1c9c77.0048.GAE@google.com>
Subject: [syzbot ci] Re: xarray: fix index jumping backwards in xas_find_marked()
From: syzbot ci <syzbot+cif1b1747c51179b79@syzkaller.appspotmail.com>
To: akpm@linux-foundation.org, heyheyco@gmail.com, 
	krystianmkaniewski@gmail.com, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org, willy@infradead.org
Cc: syzbot@lists.linux.dev, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

syzbot ci has tested the following series

[v2] xarray: fix index jumping backwards in xas_find_marked()
https://lore.kernel.org/all/20261126190847.3064508-1-heyheyco@gmail.com
* [PATCH v2] xarray: fix index jumping backwards in xas_find_marked()

and found the following issue:
UBSAN: shift-out-of-bounds in xa_find

Full report is available here:
https://ci.syzbot.org/series/c1effee3-f992-4c4c-a1f3-63e64e1fa823

***

UBSAN: shift-out-of-bounds in xa_find

tree:      mm-new
URL:       https://kernel.googlesource.com/pub/scm/linux/kernel/git/akpm/mm.git
base:      7903e5d4dcaa83ff649ac1573619e7dc35c84116
arch:      amd64
compiler:  Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
config:    https://ci.syzbot.org/builds/5a93f427-8e6a-4190-863a-de5526fa8d7c/config

------------[ cut here ]------------
UBSAN: shift-out-of-bounds in lib/xarray.c:1530:20
shift exponent 60 is too large for 32-bit type 'unsigned int'
CPU: 0 UID: 0 PID: 35 Comm: kworker/0:2 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.16.2-1 04/01/2014
Workqueue: events debugfs_reap_work
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150
 ubsan_epilogue+0xa/0x30
 __ubsan_handle_shift_out_of_bounds+0x36d/0x400
 xas_find_marked+0x106f/0x15b0
 xa_find+0x17a/0x2b0
 debugfs_reap_work+0x97/0x210
 process_scheduled_works+0xc5d/0x1650
 worker_thread+0xa47/0xfb0
 kthread+0x38b/0x480
 ret_from_fork+0x514/0xb70
 ret_from_fork_asm+0x1a/0x30
 </TASK>
---[ end trace ]---
Kernel panic - not syncing: UBSAN: panic_on_warn set ...
CPU: 0 UID: 0 PID: 35 Comm: kworker/0:2 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.16.2-1 04/01/2014
Workqueue: events debugfs_reap_work
Call Trace:
 <TASK>
 vpanic+0x26f/0x710
 panic+0xc5/0xd0
 check_panic_on_warn+0x89/0xb0
 __ubsan_handle_shift_out_of_bounds+0x36d/0x400
 xas_find_marked+0x106f/0x15b0
 xa_find+0x17a/0x2b0
 debugfs_reap_work+0x97/0x210
 process_scheduled_works+0xc5d/0x1650
 worker_thread+0xa47/0xfb0
 kthread+0x38b/0x480
 ret_from_fork+0x514/0xb70
 ret_from_fork_asm+0x1a/0x30
 </TASK>
Kernel Offset: disabled
Rebooting in 86400 seconds..


***

If these findings have caused you to resend the series or submit a
separate fix, please add the following tag to your commit message:
  Tested-by: syzbot@syzkaller.appspotmail.com

---
This report is generated by a bot. It may contain errors.
syzbot ci engineers can be reached at syzkaller@googlegroups.com.
