Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796305072;
	b=fIbF0v7tvzmfr8UClCQDydQlUy9MlOBXioDG835R/3oN51auGi8k5OhfO/8Hc8Va22tX
	 1dpZ36UHBSiPASCUayEGYzaqnZ6YOtjl47lo2NPoOuvgoJMqtRk6I1tqowVvhYBsOqJEc
	 Uw1yO833m6YYsoA5mluZAI3sMZA2qQdZveqroygvbcilhHNLYpf13oM9XrxJNf+IYR57/
	 MuCkXBjdwMd61GEBa96Oyve+AqLvvEvzUZh6eom4NgeZCSJ6irUTfBGNivi3NT+un1qZq
	 p52l2Qid5uRbQCcXPdfIrTeL1Y8CQkkqa86bxAWmwESTRuj2elATIn63BAoAPFpNQLg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305072;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=voyMZIvFmSXdhEUlbvBC1/GUPHKAZ6dCN7pMevYqF6M=;
	b=ubqHaGzUnk3JTslgIYDUBv3QhgTDkEisLJTPU4ll/dbGjN9Iw3nMaYY+Qvj93SRyIl7+
	 K+etevrt8glTmikCDHbh375q3/SRjH6JpzTPndpwwOO2Hii1b4D7ltqAaMXNHZMELrrAg
	 8Xg0xfoEXAi9lWLF281G5GAQ9kXM97o75dG3xWNzOFQnSmISAy604hP/zc0/Fi4h8lnMe
	 ySmCFt1+thqQ1VGv/N37CQ7GTaD7BkEVmm9WRS/ryfL/0sRHZNmBrfbLaOml/kmZlfunR
	 2sOwGdzof+tkOIAz7zt27zxYLgeLnE6MsCYB/l03Rff0sI85GHK7S4uB37rnJvMQRNA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=W6bzQScm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C533606A322
	for <syzbot@lists.linux.dev>; Thu,  3 Dec 2026 13:37:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C533606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=W6bzQScm
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-85a5455bd3cso7762742a34.3
        for <syzbot@lists.linux.dev>; Thu, 03 Dec 2026 05:37:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796305071; cv=none;
        d=google.com; s=arc-20260327;
        b=oLQSKaNyMdI7mwgzr1XUyU0TWRiWsAaPbfh+r914999m1Z/gWVpXqyViuEPNy70iet
         1u1kn27ul6Q2Nqm8tFtAeIj9iUzCBp4MgSdUX+rKAyAlVm/UttHDuNf8uR+yDPqk3a3x
         zOmD+34WZfz93L/jByAT00OgTpZ5h/DUsmrAx4EyLkQfbDdAxUDBAEfXh5K+ywnE0UO4
         h1y45j/7O6/zOVUtIKL+pKSpLTD+JD37qib+Kqg9LsDCgjSUs8G69iHp49LLC6vcaiSs
         6HpH0WtzOJ3rhVfN4KnJsZscDoQtt/jfXD+4CI5gTpGEV60jdWvWKgm89RaUVwDVyLH9
         7Jdw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=voyMZIvFmSXdhEUlbvBC1/GUPHKAZ6dCN7pMevYqF6M=;
        fh=b4Uj7f2ZzyY+x8YSYkovMImZlg4euPLu5IQ+il0Gv7A=;
        b=E0dWKNJv3ch28CvM7427zK+FE/DjAH6Y3XBhL8zTC7p5weAdoKIdxTKmUOatME71PE
         S1Rz2fqHYDOCOextA+DiViG7nEAJ330gz/3Ogk/Es2g8oPx7N2btx2qZl11AVD9K+Bab
         W8jAj7jZo7ii/hslbEw/tYW9/ndE0J1L4hevmIkTXOMxR9evzxSsy1obXhHExFssnn2M
         ZTO+EyS93J6FVwClAFetehOhMTx5xjCL2BlGYWPKmNpfRLl985tC5w7ea/aopvJqBFTS
         gOkTQ7CcEnWAQo2ugH2ZYgqykKZbSlMVsU1x2Lobxjwn4jTKeQFVlWMjmu9KcLyqNJDa
         p9yg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796305071; x=1796909871; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=voyMZIvFmSXdhEUlbvBC1/GUPHKAZ6dCN7pMevYqF6M=;
        b=W6bzQScmv7c+8oqU2uRY1LJJE8X3iq0QWraWHIEOzlRnf6VvAzCLUDdrkb/aQUlzjB
         TDq6A8uEYlky0JkI4J9w6NS9sq6VUaZ661ZnqV0+l9JEVcuIOJjo/uubWnbhrHxR+p3P
         eccmGnNzuzOzhNtEns1bWCc1bY4dEZkVLxhnGUh6q95Nh+3xRoaDdxA7/75FDvEdZ9CN
         +U/4DSygHKW1HP03T0CvVmiROcKRU2JwxRpZqV1J3S2JoZZW9+Lksj1mwbX37+r56OW/
         X64VBShoZfNMfNk4O3D6IomxPGSx2iT4AycjUj/s5hlG83eQ0L8CB8JtAZkvyW1E6Fqi
         8SQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796305071; x=1796909871;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=voyMZIvFmSXdhEUlbvBC1/GUPHKAZ6dCN7pMevYqF6M=;
        b=vFxG2RwqFpDvh8Qy6dmeqSw8e2JBpbJ0tMf4wn6p5GFL0+uDLrdZjNY1r9sdu64rIq
         8hYOJhRf4+JmsFD120DdL4CbYLGEAeVbip29hLIpMn9UYvyrXEri8wpcUq+ba4kJx6TI
         owl5Q+LRvahd88zt/hX/rEctbq+XIj4YAVRiQsXwe1mrOhafAZPgh5/8sye6uBnCNk2f
         xcIOvIcHGhWJh0Jyc9J3f2pv7lNmYrBgRF9i7ywjQqkHZx9Dyadzo+4o6mmasfrFSjJW
         fwpywsg+egMhDYh+CqZbphr7YIoxLM+WZDSS2dzeR+G9vj8MeB5CElh3BWtBOfN5o5e1
         Nhvw==
X-Forwarded-Encrypted: i=1; AL+hErH5NLjuqzp4C7+f92nYLsljQ/dSW4i0JnxJMuu2Oyh7zUytlz+kNfBNhPDu77T9/hnNvrElOv0=@lists.linux.dev
X-Gm-Message-State: APuU4Z+wBz9lb1OvmVibOMRCQL0UZhkg3LpxhjhhhfGG2H+Fjo8dCq7q
	o4TbKCMwK9lLkXMNFynYpG16hz8mRXvWMIhAUWdsWhsY+xJUQzAXDHfSAZg41nMSSmOne1/aBDX
	sdTvtSwE/EiujqPHmNASm/2TGEgDB70y2Zgw2Oakw
X-Gm-Gg: AZFdTZfORMh6wDbTvRSIEaW51kE/BeVH6l5sXSG8ep8nUsG1jLCvk44qIfNyJmUxaie
	3Xplvll3OkGv4cQjGyr71zRry662kmzETsJNotbkRaw3LYJH5SApzyUhO3kl7WqcYcmmREvY86E
	jsiHdxP15VFiWntC56hUI6xVi+sjyssMlkFsoRMuiAkSxTlZkOeTWL0U5o/0waM67GX21PnnbI+
	SDdAk723UrR7CDaxVKMZr5iVSXyywwD7TtO6t+DjN30zfQ0Z2Adrev+NUKuBkSAIgDIFgZHcHTo
	HYym6aiDdwxRU1ASrHRDQ6o93h3ONODV3OwQqS/utahjTLpA5IPq4+Rd7t7TGUEi84BJmWIQQS2
	KQubgqbtdufmboZibwU3u+FiDLfJHsEJu5+4oDVl7mJzTAGdZYlwMvY1KZF9lf1N+33Nmn71YC3
	XOhiWDj3JfrXUUWdzFOhj7DJeDIiLhEpAP2DB1MtM1m8xxRL46a/yaAIih6aExXjt5doT9bscOO
	khxwrH4
X-Received: by 2002:a05:6830:2642:b0:862:b1cf:cdd5 with SMTP id
 46e09a7af769-863159c721cmr46403462a34.22.1796305070665; Thu, 03 Dec 2026
 05:37:50 -0800 (PST)
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <6b1115ad.3ba11d86.1c9c77.0049.GAE@google.com>
In-Reply-To: <6b1115ad.3ba11d86.1c9c77.0049.GAE@google.com>
From: Aleksandr Nogikh <nogikh@google.com>
Date: Thu, 3 Dec 2026 14:37:38 +0100
X-Gm-Features: Aa3M54rMR4w_xrGvyu6y04HUhyhYQCbVjPkhU_3ofl9d57DaJFvQ1vP9GKOquSQ
Message-ID: <CANp29Y4V5hbY3S9DXc7jwR=P5+3DJuWUcgHXFrU6W+OeMDZWyg@mail.gmail.com>
Subject: Re: [moderation/CI] Re: ntfs: trim the sizes after a short write
To: syzbot ci <syzbot+ci89acd5f2ef43978f@syzkaller.appspotmail.com>
Cc: syzkaller-upstream-moderation@googlegroups.com, syzbot@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

#syz upstream

On Thu, Dec 3, 2026 at 8:09=E2=80=AFAM syzbot ci
<syzbot+ci89acd5f2ef43978f@syzkaller.appspotmail.com> wrote:
>
> syzbot ci has tested the following series
>
> [v12] ntfs: trim the sizes after a short write
> https://lore.kernel.org/all/20261127031053.3695758-1-zhanxusheng1024@gmai=
l.com
> * [PATCH v12] ntfs: trim the sizes after a short write
>
> and found the following issue:
> WARNING in iomap_iter
>
> Full report is available here:
> https://ci.syzbot.org/series/e9a896ef-5d0c-4800-ab40-719f4503c10a
>
> ***
>
> WARNING in iomap_iter
>
> tree:      torvalds
> URL:       https://kernel.googlesource.com/pub/scm/linux/kernel/git/torva=
lds/linux
> base:      0810bd27d7bbccb4f579f1fbb1afc98687c4c7c3
> arch:      amd64
> compiler:  Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
> config:    https://ci.syzbot.org/builds/a1ab6509-642b-4ccb-aaa7-76aab177b=
ec7/config
> syz repro: https://ci.syzbot.org/findings/87f90618-fd87-4cea-9211-3e100f9=
6a1bd/syz_repro
>
> ------------[ cut here ]------------
> iter->iomap.offset + iter->iomap.length <=3D iter->pos
> WARNING: fs/iomap/iter.c:39 at iomap_iter_done fs/iomap/iter.c:39 [inline=
], CPU#1: syz.0.20/6344
> WARNING: fs/iomap/iter.c:39 at iomap_iter+0x541/0xa80 fs/iomap/iter.c:125=
, CPU#1: syz.0.20/6344
> Modules linked in:
> CPU: 1 UID: 0 PID: 6344 Comm: syz.0.20 Not tainted syzkaller #0 PREEMPT(f=
ull)
> Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.=
16.2-1 04/01/2014
> RIP: 0010:iomap_iter_done fs/iomap/iter.c:39 [inline]
> RIP: 0010:iomap_iter+0x541/0xa80 fs/iomap/iter.c:125
> Code: 0f 0b 90 e9 3b fb ff ff e8 2c 2c 4f ff 90 0f 0b 90 e9 30 fc ff ff e=
8 1e 2c 4f ff 90 0f 0b 90 e9 61 fc ff ff e8 10 2c 4f ff 90 <0f> 0b 90 e9 c9=
 fc ff ff e8 02 2c 4f ff 90 0f 0b 90 e9 fb fc ff ff
> RSP: 0018:ffffc9000380eeb8 EFLAGS: 00010293
> RAX: ffffffff827a33a0 RBX: ffffc9000380efa8 RCX: ffff888171c50000
> RDX: 0000000000000000 RSI: 0000000000150000 RDI: 000000000013e000
> RBP: 000000000013e000 R08: ffff88811d6f788f R09: 1ffff11023adef11
> R10: dffffc0000000000 R11: ffffed1023adef12 R12: 1ffff92000701dfb
> R13: 1ffff92000701df5 R14: ffffc9000380efa0 R15: 0000000000150000
> FS:  00007fd630c3f6c0(0000) GS:ffff8882a77ed000(0000) knlGS:0000000000000=
000
> CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
> CR2: 00007fbdec814440 CR3: 000000011f964000 CR4: 00000000000006f0
> Call Trace:
>  <TASK>
>  iomap_readahead+0x3e9/0xf20 fs/iomap/buffered-io.c:751
>  ntfs_readahead+0x202/0x270 fs/ntfs/aops.c:251
>  read_pages+0x193/0x5a0 mm/readahead.c:174
>  page_cache_ra_unbounded+0x754/0x9d0 mm/readahead.c:315
>  do_page_cache_ra mm/readahead.c:348 [inline]
>  page_cache_ra_order+0xb47/0xee0 mm/readahead.c:558
>  do_sync_mmap_readahead+0x74b/0x960 mm/filemap.c:3466
>  filemap_fault+0x73d/0x12c0 mm/filemap.c:3620
>  __do_fault+0x138/0x2a0 mm/memory.c:5693
>  do_cow_fault mm/memory.c:6174 [inline]
>  do_fault mm/memory.c:6280 [inline]
>  do_pte_missing+0xfc9/0x3570 mm/memory.c:4800
>  handle_pte_fault mm/memory.c:6697 [inline]
>  __handle_mm_fault mm/memory.c:6849 [inline]
>  handle_mm_fault+0x1807/0x2f80 mm/memory.c:7016
>  faultin_page mm/gup.c:1140 [inline]
>  __get_user_pages+0x102b/0x1e90 mm/gup.c:1442
>  populate_vma_page_range+0x311/0x3f0 mm/gup.c:1878
>  __mm_populate+0x25f/0x390 mm/gup.c:1981
>  mm_populate include/linux/mm.h:4513 [inline]
>  vm_mmap_pgoff+0x36e/0x520 mm/util.c:586
>  ksys_mmap_pgoff+0x4dc/0x760 mm/mmap.c:619
>  do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
>  do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
>  entry_SYSCALL_64_after_hwframe+0x77/0x7f
> RIP: 0033:0x7fd62fda9b59
> Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 48 89 f8 48 89 f=
7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff=
 ff 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
> RSP: 002b:00007fd630c3f028 EFLAGS: 00000246 ORIG_RAX: 0000000000000009
> RAX: ffffffffffffffda RBX: 00007fd630035fa0 RCX: 00007fd62fda9b59
> RDX: 000000000000000b RSI: 0000000000b36000 RDI: 0000200000000000
> RBP: 00007fd62fe3a18b R08: 0000000000000005 R09: 0000000000000000
> R10: 0000000000022852 R11: 0000000000000246 R12: 0000000000000000
> R13: 00007fd630036038 R14: 00007fd630035fa0 R15: 00007ffd16543888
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
> [ernest.borowski.git@proton.me hyc.lee@gmail.com linkinjeon@kernel.org li=
nux-kernel@vger.kernel.org liubaolin12138@163.com ntfs@lists.linux.dev stab=
le@vger.kernel.org zhanxusheng1024@gmail.com zhanxusheng@xiaomi.com]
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
-upstream-moderation/6b1115ad.3ba11d86.1c9c77.0049.GAE%40google.com.
