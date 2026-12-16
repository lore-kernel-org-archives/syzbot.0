Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797411736;
	b=RNDRvw9AbNhLZhpvuGp5wO6KXsJXPxG5Pc8gOhqXkHDGWh5ypbGOUKYK3Yc2qVnhEtCz
	 ijpCWYuHfrogTJggIWjVHWDL5qqj97UTsJ4wfPflUpWRH1vzct+rM0xDrgYm69YHQNwGQ
	 CunNdTzNSP76bd5Rh3xQUQZZkLY3S6Q0R7hjBbslHsiKHYg1ouPlxH1o++7TIDYJvIIkg
	 5pti0+KIG+p9g2UsmuUeTjuxl/SbY4psQ2UKR4Q1nEnMsdrbmjixfiDejMSDQMXKqpVsw
	 8gKVASjWg2KztUAwvRwATeEGpQqi/03WEmyyPpWkB54zOuJUjR7LM+jSCfp+eloZ2zg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797411736;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=B9jjoOAwZtYkI2oB4JZodd2w7buK5M10NsEqw9scxTQ=;
	b=2htudfMkTuy8AkXuxB0KHSvAqHI+sDmUC9KLGPCFUmszgeXwjJDnaLIpB8SO21XtyMsj
	 i6MG/vy4zbjUcLCc7e0Vbpzi04VzXP4kVzHORtUICDR5esX8aLUTgF4HFeKbf6opDn5m0
	 55RmR4mfSJ3oQ79Bl8ZxUnoUNP+wkaadljcF+nN4UfoZLCJ8duKa1/8YG+z1EQcVZ3xGB
	 UUrBTMt3wZZ+ZJaMbdZuCm0HT/CiAgYp0pv9NdNZlK4Hj1jSliZvvfPVa/dXJVcml1Ty/
	 Uqx0Lx6zspLJgn68kTac40GKZjOOe2p6BrmmqjuJpoSENgLgQmUdYXZzw3wto34sD4A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="Q5paAH/S";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8966606A320
	for <syzbot@lists.linux.dev>; Wed, 16 Dec 2026 09:02:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8966606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Q5paAH/S
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-864b9111becso1004536a34.3
        for <syzbot@lists.linux.dev>; Wed, 16 Dec 2026 01:02:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797411735; cv=none;
        d=google.com; s=arc-20260327;
        b=BofsC5JhwhOI/CUt+gl9yABKKkSoRIx46DR9CWPKpuC1SkGgBleQqu9bAwx1yBg/N6
         Lk7fpbkRpxBkIB1bkYnIAN5HJWHyuG4NUicfF6tt8mvZulNrUEMVbuWvYF49BBGL7LY3
         UWyFuSP3gZyqeZNDpJY6rRe/mo4l1sR98UTdhbBBOHjJuLO9nlVdcf6h62IioVLzyKOx
         YiJan10YaGeZKP4UVeoH9HmTUkBMEvl/+Y4h38gweC0M2iU346JD23R1+127IcZk4J7N
         HIyrUXiCXWRhaJUmioV0g8HjlkkvcBcfK8S3GwnQdZUWE6jHVdCerniU8GKhamKkYg8W
         jC5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=B9jjoOAwZtYkI2oB4JZodd2w7buK5M10NsEqw9scxTQ=;
        fh=7IsQfTNP9mcZadvUlXV47kQnQfP9A0ofb3GkXS/ICq4=;
        b=F/nC6cnSSQ13hjiBvHSpfEBg5xz2T/89q6EhtrACW0o9hmMih8vzJS8a+o9RSE7Wj9
         wolFF7dnuLwhBvJS5nb/RXh1vpzDxkC11Ct4ZDg9K7t6QziE3aLdYoGhmt5UA673zxYI
         TK1JESPs8+6ECgmIj1FVlOUsMabZcAfFLys/KbbGVrZWGaJ4Q1r6W0XzO2fDa0Q6ecZg
         BMJqzQp8fhHrD3uPL2IBbSwl8NzSeVrpo5ge8kWWLFy4//UFAS6lCTkfQr85y+XaUL7G
         E9ppWzbHQ5XNdrTpBGQkDkDAQEZsjOWzJL6MMfrGqBp/V7u32ZJSLT06HnM5cgvMRxLj
         f4Zg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797411735; x=1798016535; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=B9jjoOAwZtYkI2oB4JZodd2w7buK5M10NsEqw9scxTQ=;
        b=Q5paAH/SM26Zlb68UHB2KHM8ewdYVSbHoHEzrpS2xQKu5ne2FPzMpxvfTE7pP7QZss
         +uElazsSmCOHFS/NTeXMmHBvHneWf1dW2/XXlEqVM4yOJOlmnflHOmsDZWZO99uYauYG
         vdVlrgE78T79nVrzDD5ezOXccpiI6mEObcgMx10I1H2Rbddqbk+w6StSAuReQUztdeSG
         Bon7y7ARcpFL69R0qy9ctgJnIBtek8yeMvdmbRtCTR4OiPXHrNUkggJG1/EihtNOIMjL
         kD2goC0mmoPoisE1AgHUAZItHKxR4QZrtn425//eGSgJzVtdKprCW14EMefqOpKaufLW
         WJzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797411735; x=1798016535;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B9jjoOAwZtYkI2oB4JZodd2w7buK5M10NsEqw9scxTQ=;
        b=KqLufy0bYUqxzMCyI4Dz5rTMsgiI1lk2PUUuKFNLelmQ5cP8SfbxUcaV7h7WLaBkbi
         +h8AteL8Qny91XKIBXBaz5CaQfAX6RzmJ2q+W6/NsRPGsNCqFi04Q45pqP1C0gQlfWXl
         ykt6HwwopA47FkQuSrWLmyQzZkUwEJRQ7LN7CaW+MuXlOg3uN9Xutne62DQ2rhxf7P+C
         oK3i0gbLNHhpGJX1VRezw+nf+zEDClv5X49RwUKe1KNmGf4dPs5qOnBkaGoCHJ645CE4
         tiAm6M+HBoxG8MZZsElWxVdZhR5idbsdLSl8bkMFqaHXShPzTk4+hk4fZ8yElgUkxjtC
         ZOkg==
X-Forwarded-Encrypted: i=1; AL+hErEdBHKN9v9yh6PZ4/gVMPFjOtwKm3grzgZidluhUosldKjUgG80bbZtI0gBAQS8z0zIyr6Akxc=@lists.linux.dev
X-Gm-Message-State: AB4q+uHcAhVGUFL1A1JAacbBVRNQ2hS2Nm/Q92UmbGaDXWfECvGEJJR+
	0q2KF3d45KxuLhGB7YR85RHcAHwwOtZdOyOkldAs+3KVWihmGF2EU0F/n2++Mq+FqssSbV0QTJ5
	zopBvV6MSaXounv+XGYiy+GT4v8IZu3/blc0JyCWw
X-Gm-Gg: AZFdTZcXX4R0FGqO3UtymAOgza0BI3h69Fgj8c1c3UL3MHoeCkFSmRSdibjOwCP+MNg
	TVDidcAxKam0HSYGd/+uM1s+O7p7tc3AzvMp0KOpitVBUqqs4pmkV5qcxu6o7FTHPOZn2R/4ZEl
	n9l8beGorSszwvEeuD6sNH7PsaIf0AMR6T+NEgCCpLdRlL04huxpAbgiHnl+ysTEjYfXyn04/Ma
	zfz1Wwf3krX9j6LQ3TQT9TU85D768rLH+HcNK1yYCyXrdOY98gOFV1yAxouxHA85eHA518R0XDw
	RwlMi+GXK/MH6bWYZT1U5GxSLN6tkEc9zcq/AC4IzKPHp39kUC7r4jZaKqIox9olhCGLjE2AvyG
	jl59odrrkajtdhFivaJMQytjDHMLDYoLfz3Njy1Bx/LIfqXv+ILbSE6MECWdid6PzYiJX37exab
	r2b4eB347Xoma/uN/8Krfsnv53gir7HceenHRyx8TMgC83ck/b8dtkLPPJ+sA6fnWqL5jikJitS
	da0XPX0DO9ogOhDoZbH9vCYtDrMM3Q=
X-Received: by 2002:a05:6830:440e:b0:85f:ee8:26c1 with SMTP id
 46e09a7af769-866197126b2mr2289715a34.22.1797411728818; Wed, 16 Dec 2026
 01:02:08 -0800 (PST)
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <6b224e48.4d0c2b3a.33b95a.0001.GAE@google.com>
In-Reply-To: <6b224e48.4d0c2b3a.33b95a.0001.GAE@google.com>
From: Aleksandr Nogikh <nogikh@google.com>
Date: Wed, 16 Dec 2026 10:01:57 +0100
X-Gm-Features: Aa3M54pFpxgAT8A1PLFuDrjcIg2lxG-G4Wl6HwirVkOzuoPjhepKly3-FnSsHrk
Message-ID: <CANp29Y7nnYSOV7=a4TpWHyt73e0je1QcebK7YuLdPKTjZ0Q1vg@mail.gmail.com>
Subject: Re: [moderation/CI] Re: netfilter: nft_flow_offload: invalidate flows
 on MAC address change
To: syzbot ci <syzbot+ci7fe837d8817d2787@syzkaller.appspotmail.com>
Cc: syzkaller-upstream-moderation@googlegroups.com, syzbot@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

#syz upstream

On Wed, Dec 16, 2026 at 9:39=E2=80=AFAM syzbot ci
<syzbot+ci7fe837d8817d2787@syzkaller.appspotmail.com> wrote:
>
> syzbot ci has tested the following series
>
> [v1] netfilter: nft_flow_offload: invalidate flows on MAC address change
> https://lore.kernel.org/all/20261208-mt7620-nf-flowtable-mac-submit-20261=
209-v1-1-6cc35ef76424@gmail.com
> * [PATCH RFC nf] netfilter: nft_flow_offload: invalidate flows on MAC add=
ress change
>
> and found the following issue:
> WARNING in check_flush_dependency
>
> Full report is available here:
> https://ci.syzbot.org/series/924cccce-4435-4c03-b635-c94a2e40b8ba
>
> ***
>
> WARNING in check_flush_dependency
>
> tree:      axboe
> URL:       https://kernel.googlesource.com/pub/scm/linux/kernel/git/axboe=
/linux.git
> base:      6902a2bb708c4075d3de6ec18ab6a5864c4c1aa2
> arch:      amd64
> compiler:  Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
> config:    https://ci.syzbot.org/builds/c148c9e4-19ee-416e-89f7-48f783764=
01b/config
> AI triage: https://ci.syzbot.org/findings/8ffc50f8-8086-4a6f-8ae9-67836bd=
6f560/triage_trajectory
>
> bond11: (slave veth7): making interface the new active one
> ------------[ cut here ]------------
> workqueue: WQ_MEM_RECLAIM bond11:bond_mii_monitor is flushing !WQ_MEM_REC=
LAIM events_power_efficient:nf_flow_offload_work_gc
> WARNING: kernel/workqueue.c:4049 at check_flush_dependency+0x288/0x3d0, C=
PU#0: kworker/u8:2/5646
> Modules linked in:
> CPU: 0 UID: 0 PID: 5646 Comm: kworker/u8:2 Not tainted syzkaller #0 PREEM=
PT(full)
> Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.=
16.2-1 04/01/2014
> Workqueue: bond11 bond_mii_monitor
> RIP: 0010:check_flush_dependency+0x30a/0x3d0
> Code: e8 03 48 b9 00 00 00 00 00 fc ff df 80 3c 08 00 74 08 4c 89 f7 e8 b=
6 2b b2 00 49 8b 16 4c 89 ef 48 89 ee 48 89 d9 4c 8b 04 24 <67> 48 0f b9 3a=
 e9 54 ff ff ff 44 89 f1 80 e1 07 80 c1 03 38 c1 0f
> RSP: 0018:ffffc90004646ba0 EFLAGS: 00010046
> RAX: 1ffff1102d87abc3 RBX: ffff888100069d78 RCX: ffff888100069d78
> RDX: ffffffff86b88360 RSI: ffff88810ff39178 RDI: ffffffff91c11530
> RBP: ffff88810ff39178 R08: ffffffff8a3c9ad0 R09: 1ffff1100423b13e
> R10: dffffc0000000000 R11: ffffed100423b13f R12: ffff88811b4e5008
> R13: ffffffff91c11530 R14: ffff88816c3d5e18 R15: ffff88816c3d5e20
> FS:  0000000000000000(0000) GS:ffff88818bdf2000(0000) knlGS:0000000000000=
000
> CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
> CR2: 000000110c25cd4a CR3: 00000001159ea000 CR4: 00000000000006f0
> Call Trace:
>  <TASK>
>  __flush_work+0x2c7/0xd30
>  nf_flow_table_gc_cleanup+0x2da/0x330
>  nf_flow_table_cleanup+0xab/0x100
>  flow_offload_netdev_event+0x60/0x80
>  notifier_call_chain+0x1a5/0x3d0
>  netif_set_mac_address+0x393/0x4d0
>  dev_set_mac_address+0x10e/0x220
>  alb_set_slave_mac_addr+0x1bc/0x2f0
>  alb_swap_mac_addr+0x230/0x340
>  bond_alb_handle_active_change+0xbb7/0xe50
>  bond_change_active_slave+0x1098/0x36d0
>  bond_select_active_slave+0x8a6/0xcd0
>  bond_mii_monitor+0x3684/0x3950
>  process_scheduled_works+0xc5d/0x1650
>  worker_thread+0xa47/0xfb0
>  kthread+0x38b/0x480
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
> [coreteam@netfilter.org davem@davemloft.net devnull@kernel.org dormancygr=
ace@gmail.com fw@strlen.de netfilter-devel@vger.kernel.org pablo@netfilter.=
org phil@nwl.cc]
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
-upstream-moderation/6b224e48.4d0c2b3a.33b95a.0001.GAE%40google.com.
