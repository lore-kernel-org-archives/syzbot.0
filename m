Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798142121;
	b=iQolg7N9z1CNz6ogioaaml/dEKPeWjgLOHEb69Ks6ftYuGE9OG3C28q+v6OzPCC+Gz7m
	 kY2WzZVCDsSfrKxhU04Llj1j2vsMxoyws/oKHcQWBcA7+KLLDpRwowTrYueV80v48hXcX
	 Ae02lygY+usOTEAM+uBBj7NrmshlucHbSZwZ3Y/Bl8/CKzt67+MvXgGRvXkqyiNNPKyvL
	 qf+bhcCaWpHV2puBNKWhTLLOiiSLjdg0y/W8n3t0uhFrGevJshUptPcpkCkS+ceWYX9Ob
	 6+Pn3JG1FHDWZQ5keIERQcpsWxuK2wGE3/3KWSf6S+8DGO4HIilnOZEieOZMrO7p/ag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798142121;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4a3PK3aYhrm6ZYtbSwSsZHe3xlnSkxGdfoVhyVn53Bg=;
	b=r1gGb6e6GZfc/okcAbCszmotbfBbyK5ZqenukbRhZnvVp8ZOGQQibDzMkFj70+JocSEC
	 87M+DLYwDX/Nf/MZabNhmwN39QjBymE6Ae+PudOt2Zuzm5OrC7xA+KTI1mHfzFHIDzU9l
	 t7FODHZx9vJsOYTCrqOTwFBy3zIqARFs7IEIeTyEIttgvpHjPTi4AQASlJdnxHdeLu7CD
	 +JxJhs3W/muckX1ab0PgPIEKdG8ROkNWRD2IBjmT7XpGMQ6qD1+I67Gmuo/963BXCzV7c
	 Py42TjRzMoj3U85B4PUO7OPBHJoz5KAPMjISC+Ccv5Pznb7yIWG0ahQdEOtw80h+v5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pcapYDom;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BFF9606A31A
	for <syzbot@lists.linux.dev>; Thu, 24 Dec 2026 19:55:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BFF9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pcapYDom
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-72fdbc0d8f7so1686364eaf.2
        for <syzbot@lists.linux.dev>; Thu, 24 Dec 2026 11:55:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798142119; cv=none;
        d=google.com; s=arc-20260327;
        b=SW6WtyFnU0Qw/1L6Zzybd0XRQ0piil4IMli9BRZ+5Fno+8V/071YMjLvKpA5G4MGaF
         jIemj7KZiwJJ4rZ9Fw++vRKJDnwkRxgC89Ui3qSBFJ/iLt0w7OwKI/EYBE+QQu/5EMZ0
         YaF6DlOh41vn6tE7yG/NstGYbfMGE1XW4xSuK2Z02rrDvzOwNJum2V6w1YLefdHOOzEg
         KNiTioyYWzXzFtqCGGGv0I6YlAwF35+VumO+aURfL0Bv3EYxxODcKDXGHrWdfKpL7OG6
         6Wyex6jQgkNz8U44b8+/xKS/C34iWgJPYJKhLZH5jjdywaX5nnXgUcjmB6pbkHJB6udL
         zNCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4a3PK3aYhrm6ZYtbSwSsZHe3xlnSkxGdfoVhyVn53Bg=;
        fh=NQ/8JKXJf66ZTXsce8TrA26WWDFN81BV7Q3mcSjvmq4=;
        b=X2wItQShaSM252XXsN9vxeGIdIevNN5tGCoSvGxQdlolfPUothJDkBp8e53T1F7qk5
         LvXS6nZcVisoI4az2M/DZA1Cr8/Ll9cWHxt8IMdZmOJqHsCMfWbw2ZZeH07w/9AttZmC
         /m3yEaV8tvRdPGsU/b1FhWrmBJmfgHxeMNDRGCdx66XHBnoZE09WYrLUG2Gw/Y/Xx71w
         sE91O5Of8TJxgfyFq/664iDC10Zs+S/RP86jXrQxUOl6C8jqsoD8xrwCnjpCkLL95EwZ
         +t00OuRFRPz3tM0n7bZlsnCTx2kviepTHhnkUKWx7j+HH7KNg7HStULHH/7ik5XrrZ0s
         sLpQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798142119; x=1798746919; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4a3PK3aYhrm6ZYtbSwSsZHe3xlnSkxGdfoVhyVn53Bg=;
        b=pcapYDomINXhGmygknBY+ceKDOT2Bl8DdspGeCy0lt5mo7pQqiwSRo2m0mPxtNWZq0
         dou5QRvg+/fgQWJCOWNfkk6mGlNKZUnymSimetW5fDD+v4WguJpaEdZ90K9FORbJihv0
         Hxq15rKNJTUz66k3nZDIA245B4DVjsTJa/t6eyCjxk5WqOWvVk8uJdQ+VtflF5R/oJ2r
         lfxSqGRb9l1lVsH9XeZdZhrjy2m7iMbW8KNGhS3BvJi0ect0Nn4SjoltV7avs2mO70Bf
         uHcv0kW8IxDx2Jb1YgGVdaSs5zIWgNimtewheof5sFPCTSdZpCGtAXMUMpB0QWD03mYC
         W9JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798142119; x=1798746919;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4a3PK3aYhrm6ZYtbSwSsZHe3xlnSkxGdfoVhyVn53Bg=;
        b=qpbxOMnzy5LsPLPNaeAg8bpq7/7by4Rs11Ka04/pVFK01W71c12+fJDCl59yH5EplB
         nSPHXbViTHcynERhznkOZqUq6FdP0/bgvKUd5ZiB4XaoR3ed0bC+vtujHFHAD6XronVi
         82N+qMilW/RvEH/bEKqbQN5ltvhqDmfhaeKHxis0wfYV07C8AeKOVkOJgpp0RUuWRj8k
         JzZPujDRXVKJaxpv+rBeoqNrMCEDjBAR05tFEXIQUhnnqEK7sXc8aQVcZMj+J6I7gB0t
         ie0+PxSyLA+B6lGdn5RTbxcH/APiuriAFF90JOWIiFWzq5EMC9PgW2LGlQVn/i5MW1iv
         JWNw==
X-Forwarded-Encrypted: i=1; AL+hErHiLShSL6zSZkN5oPB5pi38QXSscdcwb76U9nc0dv3Z5HMt0pGmbde0Ul74L+6eRof3e1tNJX8=@lists.linux.dev
X-Gm-Message-State: AB4q+uF/eAY5t9wr+H3jWnnejYJ0hodT6ICCkLOCdYEUm+TSMw5Nl+Th
	ZAr0pBXP5RLEIpJ40QcetkRPZjFqM9uCNf8Gtxv6rKHfoOE8IQ6iogpiYg/Fi4cXTTrKSLVOhv8
	sq2/bEh1eEsPLssYJNJfnXGB/EHg2jASXnu+FBmwi
X-Gm-Gg: AZFdTZc0fZJxoyaoYGs4logOKqdhm+5FJDAMBCmz/1kIj1Ei5zrRgRD0h8KZKWop47i
	z2XBLG/uG6Xxf77qHKTNEntc0b0GDabci0IRTI/NMksDx+XLx7nuiDXps0f1afRWKsHb6FblWUp
	JZEh4ObY7iUzwlX6FaOSbdlKaJAMgFccBkLaI+MRdTk0fxu2Yi1TL3Ny/zJeySiCe4kVA6jL64Y
	VU+idiUtXJEDXpebhYt5n1N00uPzJuNIR89waSxbfoLkgEC+DdKcs2nRW2MUg01LFYrfzlWW3Uu
	AT4eeS/y9OECUAhWKpLcreyNtI+bjYFBcPw2cf7o7+9dGcHj6bc4U+TGPFogZXVotlubMWET3Bu
	Vl7HeX9cHxrWldETqct6WSuuKVXuv0bSektwmXpYKKsN2j7bXL0za5oHaeWfsCVcBHzCFxrkKz/
	QdX9ScoD7fK99ahXNSeiEAZDcjxmPN5edya4QWdbNozNgVroibWt7NwC6UVQ5/Wj0b0FqdoNpQH
	BDJTRgtzgHxN6U4HRqZ6OrVsP+KOD9W
X-Received: by 2002:a05:6820:2d06:b0:71c:5dc6:e36d with SMTP id
 006d021491bc7-73ac9795d4emr7514324eaf.86.1798142118873; Thu, 24 Dec 2026
 11:55:18 -0800 (PST)
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <6b2d6f39.0ec92fba.aa95.0025.GAE@google.com>
In-Reply-To: <6b2d6f39.0ec92fba.aa95.0025.GAE@google.com>
From: Aleksandr Nogikh <nogikh@google.com>
Date: Thu, 24 Dec 2026 20:55:07 +0100
X-Gm-Features: Aa3M54pjvKUIZ4sq7LH2IK6LQ6D9-BpT2nAMLIqnjdQqlSjt3wuOCsQ7pUWXZDY
Message-ID: <CANp29Y7m9jJcs4ryYUGmDFwWvzJ8-fycXVufuowYvVSXu9fGSw@mail.gmail.com>
Subject: Re: [moderation/CI] Re: md/raid0: support single- and cross-chunk I/O polling
To: syzbot ci <syzbot+ci9747e21121b903c2@syzkaller.appspotmail.com>
Cc: syzkaller-upstream-moderation@googlegroups.com, syzbot@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

#syz upstream

On Thu, Dec 24, 2026 at 8:15=E2=80=AFPM syzbot ci
<syzbot+ci9747e21121b903c2@syzkaller.appspotmail.com> wrote:
>
> syzbot ci has tested the following series
>
> [v2] md/raid0: support single- and cross-chunk I/O polling
> https://lore.kernel.org/all/20261217065839.3994629-1-changfengnan@bytedan=
ce.com
> * [PATCH v2 1/3] block: fall back to IRQ queue when poll tag allocation w=
ould sleep
> * [PATCH v2 2/3] md: add polled clone and suspend deferral infrastructure
> * [PATCH v2 3/3] md/raid0: support single- and cross-chunk I/O polling
>
> and found the following issue:
> WARNING in __alloc_workqueue
>
> Full report is available here:
> https://ci.syzbot.org/series/1c8ed009-a598-4722-8f13-8f861b3ba4e2
>
> ***
>
> WARNING in __alloc_workqueue
>
> tree:      axboe
> URL:       https://kernel.googlesource.com/pub/scm/linux/kernel/git/axboe=
/linux.git
> base:      b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
> arch:      amd64
> compiler:  Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
> config:    https://ci.syzbot.org/builds/5bda56bb-c236-4f0d-b677-a28bf1cef=
3c0/config
>
> pci 0000:00:01.0: [1234:1111] type 00 class 0x030000 conventional PCI end=
point
> pci 0000:00:01.0: BAR 0 [mem 0xfd000000-0xfdffffff pref]
> pci 0000:00:01.0: BAR 2 [mem 0xfebf0000-0xfebf0fff]
> pci 0000:00:01.0: ROM [mem 0xfebe0000-0xfebeffff pref]
> pci 0000:00:01.0: Video device with shadowed ROM at [mem 0x000c0000-0x000=
dffff]
> pci 0000:00:02.0: [1af4:1005] type 00 class 0x00ff00 conventional PCI end=
point
> pci 0000:00:02.0: BAR 0 [io  0xc080-0xc09f]
> pci 0000:00:02.0: BAR 1 [mem 0xfebf1000-0xfebf1fff]
> pci 0000:00:02.0: BAR 4 [mem 0xfe000000-0xfe003fff 64bit pref]
> pci 0000:00:03.0: [8086:100e] type 00 class 0x020000 conventional PCI end=
point
> pci 0000:00:03.0: BAR 0 [mem 0xfebc0000-0xfebdffff]
> pci 0000:00:03.0: BAR 1 [io  0xc000-0xc03f]
> pci 0000:00:03.0: ROM [mem 0xfeb80000-0xfebbffff pref]
> pci 0000:00:1f.0: [8086:2918] type 00 class 0x060100 conventional PCI end=
point
> pci 0000:00:1f.0: quirk: [io  0x0600-0x067f] claimed by ICH6 ACPI/GPIO/TC=
O
> pci 0000:00:1f.2: [8086:2922] type 00 class 0x010601 conventional PCI end=
point
> pci 0000:00:1f.2: BAR 4 [io  0xc0a0-0xc0bf]
> pci 0000:00:1f.2: BAR 5 [mem 0xfebf2000-0xfebf2fff]
> pci 0000:00:1f.3: [8086:2930] type 00 class 0x0c0500 conventional PCI end=
point
> pci 0000:00:1f.3: BAR 4 [io  0x0700-0x073f]
> ACPI: PCI: Interrupt link LNKA configured for IRQ 10
> ACPI: PCI: Interrupt link LNKB configured for IRQ 10
> ACPI: PCI: Interrupt link LNKC configured for IRQ 11
> ACPI: PCI: Interrupt link LNKD configured for IRQ 11
> ACPI: PCI: Interrupt link LNKE configured for IRQ 10
> ACPI: PCI: Interrupt link LNKF configured for IRQ 10
> ACPI: PCI: Interrupt link LNKG configured for IRQ 11
> ACPI: PCI: Interrupt link LNKH configured for IRQ 11
> ACPI: PCI: Interrupt link GSIA configured for IRQ 16
> ACPI: PCI: Interrupt link GSIB configured for IRQ 17
> ACPI: PCI: Interrupt link GSIC configured for IRQ 18
> ACPI: PCI: Interrupt link GSID configured for IRQ 19
> ACPI: PCI: Interrupt link GSIE configured for IRQ 20
> ACPI: PCI: Interrupt link GSIF configured for IRQ 21
> ACPI: PCI: Interrupt link GSIG configured for IRQ 22
> ACPI: PCI: Interrupt link GSIH configured for IRQ 23
> iommu: Default domain type: Translated
> iommu: DMA domain TLB invalidation policy: lazy mode
> SCSI subsystem initialized
> ACPI: bus type USB registered
> usbcore: registered new interface driver usbfs
> usbcore: registered new interface driver hub
> usbcore: registered new device driver usb
> mc: Linux media interface: v0.10
> videodev: Linux video capture interface: v2.00
> pps_core: LinuxPPS API ver. 1 registered
> pps_core: Software ver. 5.3.6 - Copyright 2005-2007 Rodolfo Giometti <gio=
metti@linux.it>
> PTP clock support registered
> ------------[ cut here ]------------
> workqueue: md_defer is using neither WQ_PERCPU or WQ_UNBOUND. Setting WQ_=
PERCPU.
> WARNING: kernel/workqueue.c:6151 at __alloc_workqueue+0x1e4b/0x21d0, CPU#=
0: swapper/0/1
> Modules linked in:
> CPU: 0 UID: 0 PID: 1 Comm: swapper/0 Not tainted syzkaller #0 PREEMPT(ful=
l)
> Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.=
16.2-1 04/01/2014
> RIP: 0010:__alloc_workqueue+0x1e4e/0x21d0
> Code: 58 8d 39 00 90 0f 0b 90 e9 87 fd ff ff e8 4a 8d 39 00 90 0f 0b 90 e=
9 79 fd ff ff e8 3c 8d 39 00 48 8d 3d 75 61 31 10 4c 89 f6 <67> 48 0f b9 3a=
 8b 5c 24 20 81 cb 00 01 00 00 e9 99 e4 ff ff e8 19
> RSP: 0000:ffffc90000067770 EFLAGS: 00010293
> RAX: ffffffff818fa3f4 RBX: 0000000000000000 RCX: ffff888102aa5a00
> RDX: 0000000000000000 RSI: ffff8881088e8d78 RDI: ffffffff91c10570
> RBP: ffffc900000678c0 R08: ffff888102aa5a00 R09: 0000000000000002
> R10: 0000000000000102 R11: 0000000000000000 R12: dffffc0000000000
> R13: ffff8881088e8c00 R14: ffff8881088e8d78 R15: ffff8881088e8d18
> FS:  0000000000000000(0000) GS:ffff88818bdf9000(0000) knlGS:0000000000000=
000
> CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
> CR2: ffff88823ffff000 CR3: 000000000ff48000 CR4: 00000000000006f0
> Call Trace:
>  <TASK>
>  alloc_workqueue_noprof+0xe3/0x210
>  md_init+0x4a/0x160
>  do_one_initcall+0x250/0x870
>  do_initcall_level+0x10a/0x1a0
>  do_initcalls+0x59/0xa0
>  kernel_init_freeable+0x29d/0x3e0
>  kernel_init+0x22/0x1d0
>  ret_from_fork+0x514/0xb70
>  ret_from_fork_asm+0x1a/0x30
>  </TASK>
>
>
> ***
>
> If these findings have caused you to resend the series or submit a
> separate fix, please add the following tag to your commit message:
>   Tested-by: syzbot@syzkaller.appspotmail.com
>
> ---
> This report is generated by a bot. It may contain errors.
> syzbot ci engineers can be reached at syzkaller@googlegroups.com.
>
> The email will later be sent to:
> [axboe@kernel.dk changfengnan@bytedance.com hch@lst.de linux-block@vger.k=
ernel.org linux-kernel@vger.kernel.org linux-raid@vger.kernel.org magiclina=
n@didiglobal.com song@kernel.org xiao@kernel.org yukuai@fygo.io]
>
> If the report looks fine to you, reply with:
> #syz upstream
>
> If the report is a false positive, reply with
> #syz invalid
>
> --
> You received this message because you are subscribed to the Google Groups=
 "syzkaller-upstream-moderation" group.
> To unsubscribe from this group and stop receiving emails from it, send an=
 email to syzkaller-upstream-moderation+unsubscribe@googlegroups.com.
> To view this discussion visit https://groups.google.com/d/msgid/syzkaller=
-upstream-moderation/6b2d6f39.0ec92fba.aa95.0025.GAE%40google.com.
