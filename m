Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798142140;
	b=nSEK/suZzZ1zLApxQXJTgwzy0ce2l6mQkw5WqF2KBkEtlIMIRKdv1DMoMb/G+tHmBKKY
	 j6hrKA/G2oSq7Cva2v0eNMVvkr/TrMbEyUYknG4WxwaK/zPjPC0/tQE1vckRQ0Y7HGPyK
	 9sCfo+Pydus9lmNRnbe8+wPa3flFiy3o+FbGlX2JDbG0Dc7uaTqD2GmU2GAhQBUTNdZHM
	 eGZW2S5LBlnSnttYyNY1mt2W3x0oem9VqpyMSwUsQQ641lPIShn5OAe47QVqWIwrKIoQw
	 ogns5zfXOZtyESYYyee14ewcpdx4WJxni0fD29btklkjGW/wBHpy5cbg3NFomad4cQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798142140;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 MIME-Version:X-Received:Date:In-Reply-To:X-Google-Appengine-App-Id:
	 X-Google-Appengine-App-Id-Alias:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=eR844v+RndVU62cOPYQVRJtxMwWpn/Eqd0swjujx5Xw=;
	b=LBQFFaqvML0T4xpMXFUc3XsqOj4/CGEU9m/6wdCy0kMbdGxxYP2ONuDonV6djxmj+odP
	 LqKKX6ONimdxrsI64SSIZhvcfXonLl61ynpTLmA2xL6K+U3u+UW8+sK6p5tAcrm1hk9De
	 Pi1IYJqm7gZKN4hrNQhrnAuRgFswyO1ARhZ+EgmyssC5MqsYvURJTeOfV9ONec0J5f66r
	 aAPQrXr/e1KMjFpOYx/rV+X6PLMSKsBx0uS426bpxbfVLlaglkfa5Sa3dlxEJM6busDQV
	 5oAyUICMABqDVruy36233J3kU/HUJUxSjJxYy/fRpagJJK2dIXKfaXPEJN8GYiwyJxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CC63606A31A
	for <syzbot@lists.linux.dev>; Thu, 24 Dec 2026 19:55:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CC63606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-58891a2cee5so3133329b6e.0
        for <syzbot@lists.linux.dev>; Thu, 24 Dec 2026 11:55:38 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798142138; x=1798746938;
        h=content-type:cc:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=eR844v+RndVU62cOPYQVRJtxMwWpn/Eqd0swjujx5Xw=;
        b=OPiJ45/atdQAha5VQgN4yFUKrOfskooCyOkt66c7l0kgFi9n7ZmQDuuQ2pe7e75t8p
         BomkEFN+Q/tlXfcE5fA5y79doIVpA64U3363vHcV5eE7p1Kch6j751pfXX5zsZ5BocXg
         V/kIzNYzaL9C/jN2r2XJxkV+Gh7jNKieUqQH2OXSGvH582SiOf0DOzLsVCK123odmVD+
         JYfor0MbiXe05cXr/RIv+6BXg4k5BScF/eJSBVUo8bQTN5SCfouWb9TtUNw4GIXGUbIa
         5CoMRRCz7k3RTc8vzKyB14u2q2dCcibOfgjc/82GTplMJsNhcaJwvAENZxGF866EGiQq
         APOw==
X-Gm-Message-State: AB4q+uEY+Wm293nVyL5YPttF+i8a0u6OaiUqOm7EW9TGNqsDY7mycXLh
	KU7qteTS+ti4Zzwp/3SMupzM7sTBpDWGVjY+/G2eLVc7E+bgDF299WYIpLmic3KpZ0wSgwXySDz
	2Uh5WMj1woLGVMt1ETVGeafz9x9pFQ0jd2GBsQ4n0TFeerfs8w146vkSIQLM=
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:3c4c:b0:4c3:bc6a:a328 with SMTP id
 5614622812f47-5899cdb9cb3mr9696746b6e.31.1798142138154; Thu, 24 Dec 2026
 11:55:38 -0800 (PST)
Date: Thu, 24 Dec 2026 11:55:38 -0800
In-Reply-To: <20261217065839.3994629-1-changfengnan@bytedance.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b2d78ba.814921c8.554b7.0004.GAE@google.com>
Subject: [syzbot ci] Re: md/raid0: support single- and cross-chunk I/O polling
From: syzbot ci <syzbot+ci66c1da3979dc0bd6@syzkaller.appspotmail.com>
To: axboe@kernel.dk, changfengnan@bytedance.com, hch@lst.de, 
	linux-block@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-raid@vger.kernel.org, magiclinan@didiglobal.com, song@kernel.org, 
	xiao@kernel.org, yukuai@fygo.io
Cc: syzbot@lists.linux.dev, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

syzbot ci has tested the following series

[v2] md/raid0: support single- and cross-chunk I/O polling
https://lore.kernel.org/all/20261217065839.3994629-1-changfengnan@bytedance.com
* [PATCH v2 1/3] block: fall back to IRQ queue when poll tag allocation would sleep
* [PATCH v2 2/3] md: add polled clone and suspend deferral infrastructure
* [PATCH v2 3/3] md/raid0: support single- and cross-chunk I/O polling

and found the following issue:
WARNING in __alloc_workqueue

Full report is available here:
https://ci.syzbot.org/series/1c8ed009-a598-4722-8f13-8f861b3ba4e2

***

WARNING in __alloc_workqueue

tree:      axboe
URL:       https://kernel.googlesource.com/pub/scm/linux/kernel/git/axboe/linux.git
base:      b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
arch:      amd64
compiler:  Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
config:    https://ci.syzbot.org/builds/5bda56bb-c236-4f0d-b677-a28bf1cef3c0/config

pci 0000:00:01.0: [1234:1111] type 00 class 0x030000 conventional PCI endpoint
pci 0000:00:01.0: BAR 0 [mem 0xfd000000-0xfdffffff pref]
pci 0000:00:01.0: BAR 2 [mem 0xfebf0000-0xfebf0fff]
pci 0000:00:01.0: ROM [mem 0xfebe0000-0xfebeffff pref]
pci 0000:00:01.0: Video device with shadowed ROM at [mem 0x000c0000-0x000dffff]
pci 0000:00:02.0: [1af4:1005] type 00 class 0x00ff00 conventional PCI endpoint
pci 0000:00:02.0: BAR 0 [io  0xc080-0xc09f]
pci 0000:00:02.0: BAR 1 [mem 0xfebf1000-0xfebf1fff]
pci 0000:00:02.0: BAR 4 [mem 0xfe000000-0xfe003fff 64bit pref]
pci 0000:00:03.0: [8086:100e] type 00 class 0x020000 conventional PCI endpoint
pci 0000:00:03.0: BAR 0 [mem 0xfebc0000-0xfebdffff]
pci 0000:00:03.0: BAR 1 [io  0xc000-0xc03f]
pci 0000:00:03.0: ROM [mem 0xfeb80000-0xfebbffff pref]
pci 0000:00:1f.0: [8086:2918] type 00 class 0x060100 conventional PCI endpoint
pci 0000:00:1f.0: quirk: [io  0x0600-0x067f] claimed by ICH6 ACPI/GPIO/TCO
pci 0000:00:1f.2: [8086:2922] type 00 class 0x010601 conventional PCI endpoint
pci 0000:00:1f.2: BAR 4 [io  0xc0a0-0xc0bf]
pci 0000:00:1f.2: BAR 5 [mem 0xfebf2000-0xfebf2fff]
pci 0000:00:1f.3: [8086:2930] type 00 class 0x0c0500 conventional PCI endpoint
pci 0000:00:1f.3: BAR 4 [io  0x0700-0x073f]
ACPI: PCI: Interrupt link LNKA configured for IRQ 10
ACPI: PCI: Interrupt link LNKB configured for IRQ 10
ACPI: PCI: Interrupt link LNKC configured for IRQ 11
ACPI: PCI: Interrupt link LNKD configured for IRQ 11
ACPI: PCI: Interrupt link LNKE configured for IRQ 10
ACPI: PCI: Interrupt link LNKF configured for IRQ 10
ACPI: PCI: Interrupt link LNKG configured for IRQ 11
ACPI: PCI: Interrupt link LNKH configured for IRQ 11
ACPI: PCI: Interrupt link GSIA configured for IRQ 16
ACPI: PCI: Interrupt link GSIB configured for IRQ 17
ACPI: PCI: Interrupt link GSIC configured for IRQ 18
ACPI: PCI: Interrupt link GSID configured for IRQ 19
ACPI: PCI: Interrupt link GSIE configured for IRQ 20
ACPI: PCI: Interrupt link GSIF configured for IRQ 21
ACPI: PCI: Interrupt link GSIG configured for IRQ 22
ACPI: PCI: Interrupt link GSIH configured for IRQ 23
iommu: Default domain type: Translated
iommu: DMA domain TLB invalidation policy: lazy mode
SCSI subsystem initialized
ACPI: bus type USB registered
usbcore: registered new interface driver usbfs
usbcore: registered new interface driver hub
usbcore: registered new device driver usb
mc: Linux media interface: v0.10
videodev: Linux video capture interface: v2.00
pps_core: LinuxPPS API ver. 1 registered
pps_core: Software ver. 5.3.6 - Copyright 2005-2007 Rodolfo Giometti <giometti@linux.it>
PTP clock support registered
------------[ cut here ]------------
workqueue: md_defer is using neither WQ_PERCPU or WQ_UNBOUND. Setting WQ_PERCPU.
WARNING: kernel/workqueue.c:6151 at __alloc_workqueue+0x1e4b/0x21d0, CPU#0: swapper/0/1
Modules linked in:
CPU: 0 UID: 0 PID: 1 Comm: swapper/0 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.16.2-1 04/01/2014
RIP: 0010:__alloc_workqueue+0x1e4e/0x21d0
Code: 58 8d 39 00 90 0f 0b 90 e9 87 fd ff ff e8 4a 8d 39 00 90 0f 0b 90 e9 79 fd ff ff e8 3c 8d 39 00 48 8d 3d 75 61 31 10 4c 89 f6 <67> 48 0f b9 3a 8b 5c 24 20 81 cb 00 01 00 00 e9 99 e4 ff ff e8 19
RSP: 0000:ffffc90000067770 EFLAGS: 00010293
RAX: ffffffff818fa3f4 RBX: 0000000000000000 RCX: ffff888102aa5a00
RDX: 0000000000000000 RSI: ffff8881088e8d78 RDI: ffffffff91c10570
RBP: ffffc900000678c0 R08: ffff888102aa5a00 R09: 0000000000000002
R10: 0000000000000102 R11: 0000000000000000 R12: dffffc0000000000
R13: ffff8881088e8c00 R14: ffff8881088e8d78 R15: ffff8881088e8d18
FS:  0000000000000000(0000) GS:ffff88818bdf9000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: ffff88823ffff000 CR3: 000000000ff48000 CR4: 00000000000006f0
Call Trace:
 <TASK>
 alloc_workqueue_noprof+0xe3/0x210
 md_init+0x4a/0x160
 do_one_initcall+0x250/0x870
 do_initcall_level+0x10a/0x1a0
 do_initcalls+0x59/0xa0
 kernel_init_freeable+0x29d/0x3e0
 kernel_init+0x22/0x1d0
 ret_from_fork+0x514/0xb70
 ret_from_fork_asm+0x1a/0x30
 </TASK>


***

If these findings have caused you to resend the series or submit a
separate fix, please add the following tag to your commit message:
  Tested-by: syzbot@syzkaller.appspotmail.com

---
This report is generated by a bot. It may contain errors.
syzbot ci engineers can be reached at syzkaller@googlegroups.com.
