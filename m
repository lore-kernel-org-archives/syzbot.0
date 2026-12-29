Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798505121;
	b=mGkoEIUbe7tRi4yDF7kGC189xCjj8Y0BxdSHyms8vXUA8G9JirYZgWUfvMBR/lWAMbpl
	 ThC4OXZwfbV2I30oSr4Km/Guqa1X+PmrkXNlZYiiWFrQBY18sf/bHk+8jVr1YGJIQnTY+
	 7HteaXvkYn74AASftuGs3p+EoNuHikgq2V72R4OfMzWHtRwItKDUMdD3LxUeAiSixelsM
	 O+DoDWcXC/JzMHdV9INaeLWIUd0y6M4ZRCJx0upyuA84Nol4ofN+TICgGZl3wsqVVRI+M
	 WdEHDIMyUTMxABeEXiwoKl3zVgjK9n2LOys57Fhs/JAQ0aMPvQlv/Y4D9eY7kCS4QRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798505121;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=tHDr0ZMKaCZmWYlkxB52efqwHq10yvea1n7KDrQfrUo=;
	b=SlNRUA4ea3Vo33RI+IurD0sxjB3UyvLsMPpQBMJn4a2/9zHZq/20ckFKCTT2U+GWk7KZ
	 1/VKSl+V05fqo7iDyq9/+Zl9ktyFwIbpHlCTJ0JVWCX3CtEA/1YUgrVpeA8OA26YARNUm
	 0PtwSw1yH38Tq3nz8ngX+8wjCELGLR0XrKeMOGde6xJmdTxOLZx7TODUUbRyHQ/unfFfP
	 INZ2d8KiX+wTImIcl0v/OcMNoZTEoqtK4uUxB6nf8Ed3s2Yq75TgBz8Hq8fqgCcGMTD85
	 DzoM80hDrugaobe3q8FTSSpjttuiPPdChQUTYx3SYhgd9labVGIqHQhy7NIn41GcuOg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FGdUsu1T;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 677A7606A31F
	for <syzbot@lists.linux.dev>; Tue, 29 Dec 2026 00:45:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 677A7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FGdUsu1T
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-8686f509cc1so195319a34.0
        for <syzbot@lists.linux.dev>; Mon, 28 Dec 2026 16:45:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798505120; cv=none;
        d=google.com; s=arc-20260327;
        b=oY44OTBXQV9RSpf5+xDTozLw2EpQQ+AKO5iiicy2kw8/Yf2NUi7d7sDcXnBCfIfEkQ
         88dcYfycETG3ATz4Xu5qTRT5HXZFoR41lWSbebRBxrK6Lo7ombl49osAwHCyi1DiLdd+
         ydMEREa0tGiyhRWSujd4BYvDeJ70Ok/OaYKce858Q5g8q+u/LeQ2yDpy5A6br1cnhmYt
         S14epHd2rSgDMFojSZn3y4ipthiaeJFtejx4NcrwpLZ7wUapnUa8/dNShLyTcauMtDh9
         Nw/d6PCO37b13werh0dPK276g3DtqD2km3hgV/l7lluLDc2ZD7jQs4uJmZGtGZgYteW5
         2BYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tHDr0ZMKaCZmWYlkxB52efqwHq10yvea1n7KDrQfrUo=;
        fh=HXN2vD1RmqbO3JTFLWe5xlLeicqBARgYjYdSItwCWzU=;
        b=kUYKp4namhrFXVU4kz8SDVcmzh0eg0s44Fq/1ejyqHG1UwWA0xn9muCwA4aCblx0k6
         0X7nNOzBNQj+KdlJ2P5JAMDpJybgsqQCsb3sf9dc12uR64ee1M6K0rMRLyVozVbNTjCK
         4jL4YTwaaswxTQh3Q1UhEXPSa7FmbPu2rh/Py7y8bk/c18aOIVGA9/V3smuSBiTS2xxm
         UvfGND50PhAQT+6ujFvzLL5/Je38elic0yYTJrcy8oFLKVdsFBe6Gts2sJDmgDEV1XT+
         /owvT5kx1kRIx8chALAN+Tr2gtzwM+qOE7MwheEWo1NWcgZNtlNHuyjT/8LMQ9ZLuz5q
         8q9Q==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798505120; x=1799109920; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tHDr0ZMKaCZmWYlkxB52efqwHq10yvea1n7KDrQfrUo=;
        b=FGdUsu1TUq5Ci5z/aSTt+pX1A6CkXP3H595uYuWYBl7sH6NM2bEvJBNvmlDwa/Mqls
         3IyUP/E4V+V7MIATivDljOW4BOx3niZ5taCj0ksJWjlN9VxGxxkAZN+iQj9Pfcch+JSd
         Vxv7K1zXwYsQ9Ikurgi3blDt1O38NYy1tor4mCzklrSCEECmBJR4a6SSlxDRkq+nSYsx
         k3ljRjsr1i5EyD3eRpOPS6VTJ6yeWmE8LtiBrmAVF2+u6Rcv32UceVKOAXuzwch+pQDy
         851xz81nfZ04JOztBwPkTUde91dubHfUSIE0Hd0Hv3EwabiqAvbGqF0HwPV9EXTvbXYJ
         jFog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798505120; x=1799109920;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tHDr0ZMKaCZmWYlkxB52efqwHq10yvea1n7KDrQfrUo=;
        b=Ai+XKP3/qylLyJa5HjQh5JrGE/ZDLWRfZaqBND8XCkdP09xDbZ9XXCM/s1KAmZKq8f
         XYULowpDjGXJJtmkzEuIxxi/WFaH6rtwuKok8f88vOvSrkzGuEGnu5wC6z/MZ0b65wIA
         GmnVSzuxQ2WbYtgbhxvQGOnX8aa2GyX3FmeToKfc4i5wS9Kx2i/MsJUGbcOwbnOdenrT
         8LnegV44yEpXA4h8mQAJlKHSuUC4E16LekKMgpU18hDTjTACWazbIrcvLMvIwNDJoOcU
         HZeiISttWFjoKsg7N6B/jK9rRz/b3sEAnofJVsQu3T6k1L7PcFb1DRRCmeNUUdM5rDGO
         Cosg==
X-Forwarded-Encrypted: i=1; AL+hErGZS6Oi0s/TClNGG3rhzTdOO3V8TyVyqjGJHsPBrv2kOU3qV0IoIyuIU8Xi9zCl0+p3wDw4ouc=@lists.linux.dev
X-Gm-Message-State: AB4q+uF9VWw3PnRW7QeQkXHQdCQcn37nxyMqaq/CqGE01yhcf3rDsYBj
	JLFIeV1tG6Vgnbi6EmPsGAGXUoHilWA5JrxQQtrWlNVuNGtDVi8lg1SdgzaFmhcaATJIMHDEmOT
	BDHfyItB0cnf91CEm98YlbxoPYp6BDrhrY+F2QOF4
X-Gm-Gg: AZFdTZfCg6t05PuRT/eic9BXTbC3ApH/dFN/rvokoCaBtuFP/Go15WRCXOql0LU9qqA
	NgOlCjBFJksVp//CSVOIT+AT/vVZ17SHdrjoyPsoHiteonMAzg8Kp9+VmjVjxN0FwAQZYGAX7sm
	q1z0z9OCokfjYoDG22RwRXeJtXbx0c/gS++xY7tWBiW0v4yktcTpUtavmOPEQcboBA6Sy4xY6Jz
	U8ylf5VF4X3osoy4jK85UwlKYKPl3theQJrsKuWutomazN/TxBZBGT3tjmB+OmPGMECg7giaWsG
	N33Y9ddh/vQrnygK1HrmSoYAZQXQcMGzBc43BGyLpb8PxIQdzeFDhZSO0cAromL47EOQZ7HrxlL
	IXzD1SXZ0tsvxLbCsuZwDS0WuUjHtpqduw1sqAu7WZC5mk2pUEwNuRQJfHxqDCh6lN4AaiMUQKb
	T6GvL5+tmsArF3gne0WgRKexRRLBdpmzEOcrFgeF15XZ63yioT+SoufE9zy6H+sjJsPxvkWg==
X-Received: by 2002:a05:6830:901:b0:868:6f31:dd04 with SMTP id
 46e09a7af769-8686f31e4bemr1600663a34.3.1798505119775; Mon, 28 Dec 2026
 16:45:19 -0800 (PST)
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <6b32ed55.c835f8c0.2fdb71.0031.GAE@google.com>
In-Reply-To: <6b32ed55.c835f8c0.2fdb71.0031.GAE@google.com>
From: Aleksandr Nogikh <nogikh@google.com>
Date: Tue, 29 Dec 2026 01:45:08 +0100
X-Gm-Features: Aa3M54q-U-B4KwhG_DyBfa6ry-zB_R1GmJCBNz644iicQwj_L81zHI9P55JV5Ho
Message-ID: <CANp29Y4PdcbBeUaw73EHXRn+qUBgXYHQoWXkUZos-oK8SO-2pA@mail.gmail.com>
Subject: Re: [moderation/CI] Re: PCI/P2PDMA: Add interface for GPU DIO of
 sparse file
To: syzbot ci <syzbot+ci517ff03641c89e03@syzkaller.appspotmail.com>
Cc: syzkaller-upstream-moderation@googlegroups.com, syzbot@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

#syz upstream

On Tue, Dec 29, 2026 at 12:14=E2=80=AFAM syzbot ci
<syzbot+ci517ff03641c89e03@syzkaller.appspotmail.com> wrote:
>
> syzbot ci has tested the following series
>
> [v1] PCI/P2PDMA: Add interface for GPU DIO of sparse file
> https://lore.kernel.org/all/20261221112449.1079529-1-xue01.he@samsung.com
> * [PATCH] PCI/P2PDMA: Add interface for GPU DIO of sparse file
>
> and found the following issue:
> BUG: Bad page state in refill_objects
>
> Full report is available here:
> https://ci.syzbot.org/series/9c2bb8e4-50e7-4f31-b60d-758880e2b801
>
> ***
>
> BUG: Bad page state in refill_objects
>
> tree:      vfs
> URL:       https://kernel.googlesource.com/pub/scm/linux/kernel/git/vfs/v=
fs.git
> base:      b309d33ec57dd598b952e8a80e55d0e1b279b856
> arch:      amd64
> compiler:  Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
> config:    https://ci.syzbot.org/builds/a875fa7f-fc10-4109-b1d6-3a93d0f0f=
26e/config
> AI triage: https://ci.syzbot.org/findings/523d6d81-c02c-4c9f-8e1d-4920b2a=
aa5fa/triage_trajectory
>
> BUG: Bad page state in process syz.2.55  pfn:1be661
> page does not match folio
> page: refcount:0 mapcount:0 mapping:0000000000000000 index:0xffffffffffff=
ffff pfn:0x1be661
> ksm flags: 0x57ff00000000000(node=3D1|zone=3D2|lastcpupid=3D0x7ff)
> raw: 057ff00000000000 0000000000000000 00000000ffffffff ffffffffffffffff
> raw: ffffffffffffffff 0000000000000000 00000000ffffffff 0000000000000000
> page dumped because: nonzero pincount
> page_owner tracks the page as allocated
> page last allocated via order 3, migratetype Unmovable, gfp_mask 0xd2820(=
GFP_ATOMIC|__GFP_NOWARN|__GFP_NORETRY|__GFP_COMP|__GFP_NOMEMALLOC), pid 23,=
 tgid 23 (ksoftirqd/1), ts 52449282230
>  post_alloc_hook+0x1f9/0x250
>  get_page_from_freelist+0x220f/0x2280
>  __alloc_frozen_pages_noprof+0x1fe/0x410
>  allocate_slab+0x7d/0x5e0
>  refill_objects+0x2d5/0x350
>  __pcs_replace_empty_main+0x2c8/0x6c0
>  __kmalloc_noprof+0x476/0x710
>  ieee802_11_parse_elems_full+0x14b/0x2a10
>  ieee80211_inform_bss+0x1b3/0x1150
>  cfg80211_inform_single_bss_data+0xd9c/0x1be0
>  cfg80211_inform_bss_data+0x25b/0x3be0
>  cfg80211_inform_bss_frame_data+0x51a/0xae0
>  ieee80211_bss_info_update+0x772/0xa30
>  ieee80211_scan_rx+0x552/0xa40
>  ieee80211_rx_list+0x407b/0x4c10
>  ieee80211_rx_napi+0x1ad/0x3d0
> page last free pid 5682 tgid 5682 ts 52334786105 stack trace:
>  __free_frozen_pages+0xc97/0xd90
>  __slab_free+0x269/0x2c0
>  qlist_free_all+0x99/0x100
>  kasan_quarantine_reduce+0x148/0x160
>  __kasan_slab_alloc+0x22/0x80
>  kmem_cache_alloc_node_noprof+0x34f/0x600
>  __alloc_skb+0x1db/0x7a0
>  mld_newpack+0x165/0xcb0
>  add_grec+0x119f/0x19d0
>  mld_send_initial_cr+0x288/0x550
>  ipv6_mc_dad_complete+0x87/0x410
>  addrconf_dad_completed+0x8af/0xe60
>  addrconf_dad_work+0xcf8/0x15c0
>  process_scheduled_works+0xc3d/0x1630
>  worker_thread+0xa47/0xfb0
>  kthread+0x38b/0x480
> Modules linked in:
> CPU: 1 UID: 0 PID: 6163 Comm: syz.2.55 Not tainted syzkaller #0 PREEMPT(f=
ull)
> Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.=
16.2-1 04/01/2014
> Call Trace:
>  <TASK>
>  dump_stack_lvl+0xe8/0x150
>  bad_page+0xdc/0x120
>  free_tail_page_prepare+0x25b/0x3e0
>  __free_frozen_pages+0x930/0xd90
>  __slab_free+0x269/0x2c0
>  qlist_free_all+0x99/0x100
>  kasan_quarantine_reduce+0x148/0x160
>  __kasan_slab_alloc+0x22/0x80
>  __kmalloc_noprof+0x302/0x710
>  copy_splice_read+0x16f/0xaa0
>  splice_direct_to_actor+0x4b6/0xcb0
>  do_splice_direct+0x195/0x290
>  do_sendfile+0x52e/0x7c0
>  __se_sys_sendfile64+0x144/0x1a0
>  do_syscall_64+0x166/0x520
>  entry_SYSCALL_64_after_hwframe+0x77/0x7f
> RIP: 0033:0x7fa2b4fa9c99
> Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 48 89 f8 48 89 f=
7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff=
 ff 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
> RSP: 002b:00007fa2b5e74028 EFLAGS: 00000246 ORIG_RAX: 0000000000000028
> RAX: ffffffffffffffda RBX: 00007fa2b5235fa0 RCX: 00007fa2b4fa9c99
> RDX: 0000000000000000 RSI: 0000000000000003 RDI: 0000000000000003
> RBP: 00007fa2b503b203 R08: 0000000000000000 R09: 0000000000000000
> R10: 0000000080000001 R11: 0000000000000246 R12: 0000000000000000
> R13: 00007fa2b5236038 R14: 00007fa2b5235fa0 R15: 00007fff4998fbe8
>  </TASK>
> BUG: Bad page state in process syz.2.55  pfn:1be660
> page: refcount:-1 mapcount:0 mapping:0000000000000000 index:0xffff8881be6=
65000 pfn:0x1be660
> head: order:0 mapcount:0 entire_mapcount:1 nr_pages_mapped:0 pincount:0
> flags: 0x57ff00000000040(head|node=3D1|zone=3D2|lastcpupid=3D0x7ff)
> raw: 057ff00000000040 ffff888100041dc0 dead000000000100 0000000000000000
> raw: ffff8881be665000 0000000000100000 ffffffffffffffff 0000000000000000
> head: 057ff00000000040 ffff888100041dc0 dead000000000100 0000000000000000
> head: ffff8881be665000 0000000000100000 ffffffffffffffff 0000000000000000
> head: 057ff00000000000 0000000000000000 00000000ffffffff 0000000000000000
> head: ffffffffffffffff 0000000000000000 00000000ffffffff 0000000000000000
> page dumped because: nonzero _refcount
> page_owner tracks the page as allocated
> page last allocated via order 3, migratetype Unmovable, gfp_mask 0xd2820(=
GFP_ATOMIC|__GFP_NOWARN|__GFP_NORETRY|__GFP_COMP|__GFP_NOMEMALLOC), pid 23,=
 tgid 23 (ksoftirqd/1), ts 52449282230
>  post_alloc_hook+0x1f9/0x250
>  get_page_from_freelist+0x220f/0x2280
>  __alloc_frozen_pages_noprof+0x1fe/0x410
>  allocate_slab+0x7d/0x5e0
>  refill_objects+0x2d5/0x350
>  __pcs_replace_empty_main+0x2c8/0x6c0
>  __kmalloc_noprof+0x476/0x710
>  ieee802_11_parse_elems_full+0x14b/0x2a10
>  ieee80211_inform_bss+0x1b3/0x1150
>  cfg80211_inform_single_bss_data+0xd9c/0x1be0
>  cfg80211_inform_bss_data+0x25b/0x3be0
>  cfg80211_inform_bss_frame_data+0x51a/0xae0
>  ieee80211_bss_info_update+0x772/0xa30
>  ieee80211_scan_rx+0x552/0xa40
>  ieee80211_rx_list+0x407b/0x4c10
>  ieee80211_rx_napi+0x1ad/0x3d0
> page last free pid 5682 tgid 5682 ts 52334786105 stack trace:
>  __free_frozen_pages+0xc97/0xd90
>  __slab_free+0x269/0x2c0
>  qlist_free_all+0x99/0x100
>  kasan_quarantine_reduce+0x148/0x160
>  __kasan_slab_alloc+0x22/0x80
>  kmem_cache_alloc_node_noprof+0x34f/0x600
>  __alloc_skb+0x1db/0x7a0
>  mld_newpack+0x165/0xcb0
>  add_grec+0x119f/0x19d0
>  mld_send_initial_cr+0x288/0x550
>  ipv6_mc_dad_complete+0x87/0x410
>  addrconf_dad_completed+0x8af/0xe60
>  addrconf_dad_work+0xcf8/0x15c0
>  process_scheduled_works+0xc3d/0x1630
>  worker_thread+0xa47/0xfb0
>  kthread+0x38b/0x480
> Modules linked in:
> CPU: 1 UID: 0 PID: 6163 Comm: syz.2.55 Tainted: G    B               syzk=
aller #0 PREEMPT(full)
> Tainted: [B]=3DBAD_PAGE
> Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.=
16.2-1 04/01/2014
> Call Trace:
>  <TASK>
>  dump_stack_lvl+0xe8/0x150
>  bad_page+0xdc/0x120
>  __free_frozen_pages+0xd3b/0xd90
>  __slab_free+0x269/0x2c0
>  qlist_free_all+0x99/0x100
>  kasan_quarantine_reduce+0x148/0x160
>  __kasan_slab_alloc+0x22/0x80
>  __kmalloc_noprof+0x302/0x710
>  copy_splice_read+0x16f/0xaa0
>  splice_direct_to_actor+0x4b6/0xcb0
>  do_splice_direct+0x195/0x290
>  do_sendfile+0x52e/0x7c0
>  __se_sys_sendfile64+0x144/0x1a0
>  do_syscall_64+0x166/0x520
>  entry_SYSCALL_64_after_hwframe+0x77/0x7f
> RIP: 0033:0x7fa2b4fa9c99
> Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 48 89 f8 48 89 f=
7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff=
 ff 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
> RSP: 002b:00007fa2b5e74028 EFLAGS: 00000246 ORIG_RAX: 0000000000000028
> RAX: ffffffffffffffda RBX: 00007fa2b5235fa0 RCX: 00007fa2b4fa9c99
> RDX: 0000000000000000 RSI: 0000000000000003 RDI: 0000000000000003
> RBP: 00007fa2b503b203 R08: 0000000000000000 R09: 0000000000000000
> R10: 0000000080000001 R11: 0000000000000246 R12: 0000000000000000
> R13: 00007fa2b5236038 R14: 00007fa2b5235fa0 R15: 00007fff4998fbe8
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
> [bhelgaas@google.com brauner@kernel.org linux-fsdevel@vger.kernel.org lin=
ux-kernel@vger.kernel.org linux-pci@vger.kernel.org linux-xfs@vger.kernel.o=
rg logang@deltatee.com xue01.he@samsung.com]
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
-upstream-moderation/6b32ed55.c835f8c0.2fdb71.0031.GAE%40google.com.
