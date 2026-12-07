Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796661283;
	b=ZPMUJ1voOmwBJtOXWBx3Xq7B6Kejjfs4d4zMXOMEiuIN/xAU1m+8K1FlvdhhACX0EPkd
	 7uomoWO9kr0BvmgOVlDL1ncMpu+U4IUntG574dimXudj6QeauuBxSbDQGw2hT4FLcQsiM
	 9LsYlOo1L7nICh8VeomZSRHSMEUfx/fN0F/k/u9mruCMHgZ+khz6Hl0Or9W3fgf5LAGiW
	 i55V1Qd5tiE5fwgzZIodYQJE5m3Whx0aI4IdyNy4OoN8c6JyWpee+Ujwn44hKMRc0+AXO
	 IyGI23Le+9PFnAc3qi/Qxq8JTiBmmtVAXp/kq6cAZyn8gzroWtYhu5Lai+Xx3eBofuA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796661283;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=936G6f0c/v+5nsMeUdUUGyKgYK7c4wcde6j6c850ajo=;
	b=P4ePglWRkMPG2fohI/7EPETTi0S/BF93Nm6vH/poAQX8+7VtswF1KME6cCVsCU2GsbjV
	 +zbZtXKbNFoFKWrijc0gO9c56s74zDD0V20LJEOsPiv7zHfoeMiN0dFwFsZuiTEFI3w1g
	 NfLSo0SgXsCMWaK09N/0edWVevlIOfnjV6RfUPcGxzWakbm/p0l9XnH9RpmVxumSdxqE/
	 cwpaYPP2YAkj+WaEaE3fbUlvPbOgCT4svuU7hsQ0YVyzJHJ8tphkmuZStU93M8+/gn5S+
	 Fz666CxsmeSK/YGK/VFalUU2YvaZYrUEQiiLw8k/dILZtwtibZEmLKysDY1GOA4wRfQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=b+V9PIiq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.46
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BF0A606A321
	for <syzbot@lists.linux.dev>; Mon,  7 Dec 2026 16:34:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BF0A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=b+V9PIiq
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-91c1f548f87so45616006d6.2
        for <syzbot@lists.linux.dev>; Mon, 07 Dec 2026 08:34:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796661282; cv=none;
        d=google.com; s=arc-20260327;
        b=AA2lZz2+s8C4mWfP/1IeztiKayA5RR/G9wANoumHj1lwVrJXxXt/hB5KK4NVO/ww9b
         wHMOJ4DI5agSXmim8PClrtZJPiqEiLs2CMPsqB/pXQGTzo7aarThPP5LyNa5GBMYyPnF
         SiwwfUMsFFkxhqvSOti+XfacE/fCtkfdRSK0PswdEt2FN5erHlJ2pC05cueyFQm68AX1
         /xMyeZfKpiCS4BynW9HAWn4Nz4ojZlpwGtelCS/jUAJO04F5X4fx8kv0OIZOeOpFEU0A
         ETgsPoPgTFUJ+IBRaRBtPK0nfhNn3CB+TtgF6VcpEhbr2sWdu6V7sOJ5Cwhl2mSa/jIu
         Z0Jw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=936G6f0c/v+5nsMeUdUUGyKgYK7c4wcde6j6c850ajo=;
        fh=heS+c9b8K4EhlsDVJc/HpUTSMdqzepm2uzdUrfAyWnI=;
        b=dK5d7OdGADAsl/Ux66LxaQNwYx5w9vaec/4oAgMpjoZm4/iEz6iEjgh3yj/wfaykOk
         YVFigmMf1Ly4TcaJPBJDayTn8oWsBcT575qr7DYUtupUBp1prNJeHpDyd9CCkZ4SS37y
         oOfdKInC4ENOF4gwSASv2tqxJPIOR/0LTBRMc5tqTcDMA92C7SvUwS0ter1g2iQzmG8t
         gQTKnDT//pWbPz/SwsQPr8Zcg/fsXIT6SNMZtTNDCoTMIFTmr/jJgYOtW32z6O+popF7
         stfMwm8O+W+4a/qfT3zUO/tnhgAap+69jN89aN5+OQTMsMHVgPVPBuVkFicSfdaGL7YS
         iA4Q==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796661282; x=1797266082; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=936G6f0c/v+5nsMeUdUUGyKgYK7c4wcde6j6c850ajo=;
        b=b+V9PIiqL539KrJtgB78I3Mojm3dYvfWNsy/IW2y5yt4NG/d+cEvCVf4F62QRb2MY5
         +dC8vokdCQfIMwupXwqFvS+RurjQPgZ1wWYyii6QwSsmcXEHM44qppc+Ke294OScLFv4
         3mXadchOn85cLX4LgBLTndMlp7ApIp9wc4mK3SqICbceur48dnEXPxTt8o/5hSfjHzhb
         1zJqgGt21NHX1VIqRfL5y8uWOzm6wFUDp2BGmqWjUDYEHNHijo9UPPTGct711e3VgO5S
         M9AM9FPBu0oHOmsTgk0kKsGcw5eUrF+LCzKhPfvcMtA4WCljcfT0UFU50ocxT4QXGwD7
         Gy2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796661282; x=1797266082;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=936G6f0c/v+5nsMeUdUUGyKgYK7c4wcde6j6c850ajo=;
        b=DNDH/ubaJlECBtF6eRm4qvGr5VDonHwy5GEvulurL7v7TX5uixIPwYj9DAOHRd8c45
         3gxKiu19fVhmWqIszdNN5prKW94cMn8PAfR2QF0pwR63+bghvSZFl6WajPr+jbF4iURD
         7d36s7O9N618yD+GDgZBwqPnVCzAwZ3djdtkz9BZCHst+4wtnjNDGrSszTeFArM/62f4
         Wix+/LTGMFrazxOzkeV6qVTv64Afx0u0UHWkNSbTCv1w0/50oCg+YwcJgX057WGBXg9x
         p5lD3Jq746wIPGlfmDSEd9EfHnMNWBtiOYGkZswKoGpWtp7a9XhaZ8th37hxmFPrfx6K
         RzCQ==
X-Forwarded-Encrypted: i=1; AL+hErH6tJ8hLywP9zDHBB+uLOBk3y+uRoHYc6WRXctc1yU3R630ILicAoBetsBmoCDmqtIXPEm36vA=@lists.linux.dev
X-Gm-Message-State: AB4q+uGkNJswCrP89kmlja/RNoLEMJoxJx3iV/e+HBVliIlNXHlv0Cl3
	cnYEt2dt+9/e8VGtUJv5fMdZB8QIa/UJHOqXryw3CFXzi9V6yrf+8wk7GmNzw085LAmnY6i2a5X
	SShagSqTqXZUJfM370BdGJTDvXBv0HtgkTPXJ2aAP
X-Gm-Gg: AZFdTZfHBozwo7vqriK/9JDMG8o7mS1OVurutb9GnaZYMAFunyHCZ+ScmCiI6oGvrcb
	epodAAncFmWJGapZMxbJS3EQxxLw676ZXtND7DTk0JVtpvRn9ZSaLeDvZaQdGsSYJvoUMZajVOi
	HCUV5yCIWsMUGhW08mtd5cFIn5btUmqT+cY8lgt5SZm6csHmRtuCrE+doRuby9CRC2qN+BlLMPC
	itU4vHwxoOXvieVM+kOkiwWHjmKe+zqQARFarQDKCE/zmcIFKuI+vHr1wXhiWaG1GFETknPAQpe
	tJzTFdKJUBVG9Smk6gnRTWxWCYouW/huNkI0n+xuxu0fR+zuXXmeRm0dJrysT6K9OTmyxNks9wL
	bORZQv9xKckbDSYctV3MQpDs2/XULbvU5urFrdSkS4A1cJ9P0d7dAkDe1UwTAOBsW9olg09r+Ky
	+w1Mdwr4ypoDcR2jyKrHfwVcg=
X-Received: by 2002:ad4:5aa2:0:b0:921:dfc3:1de7 with SMTP id
 6a1803df08f44-921e267ebf9mr172634196d6.10.1796661281020; Mon, 07 Dec 2026
 08:34:41 -0800 (PST)
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261201085814.82573-1-alex000young@gmail.com> <6b16d881.7375a9b9.1d867b.110d.GAE@google.com>
In-Reply-To: <6b16d881.7375a9b9.1d867b.110d.GAE@google.com>
From: Pimyn Girgis <pimyn@google.com>
Date: Mon, 7 Dec 2026 17:34:28 +0100
X-Gm-Features: Aa3M54opACBisu7ZtxGl9KXB8V5iNij_GBADxm7NagAk6FIDmwVvW1WP3rfBKWQ
Message-ID: <CAJWNTGxGD0asuog1wj6US4vcTB1GK88YOdqdiqpQm=CDKkBjFA@mail.gmail.com>
Subject: Re: [syzbot ci] Re: netfilter: conntrack: serialize helper extension allocation
To: syzbot ci <syzbot+ci53d57d49879c4422@syzkaller.appspotmail.com>
Cc: alex000young@gmail.com, coreteam@netfilter.org, davem@davemloft.net, 
	edumazet@kernel.org, fw@strlen.de, kuba@kernel.org, netdev@vger.kernel.org, 
	netfilter-devel@vger.kernel.org, pabeni@redhat.com, pablo@netfilter.org, 
	willemb@google.com, syzbot@lists.linux.dev, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

#syz upstream


On Mon, Dec 7, 2026 at 5:02=E2=80=AFPM syzbot ci
<syzbot+ci53d57d49879c4422@syzkaller.appspotmail.com> wrote:
>
> syzbot ci has tested the following series
>
> [v1] netfilter: conntrack: serialize helper extension allocation
> https://lore.kernel.org/all/20261201085814.82573-1-alex000young@gmail.com
> * [PATCH net] netfilter: conntrack: serialize helper extension allocation
>
> and found the following issue:
> INFO: trying to register non-static key in nf_ct_helper_ext_add
>
> Full report is available here:
> https://ci.syzbot.org/series/6761df87-b76d-4b3c-80ff-3b3a54bb4242
>
> ***
>
> INFO: trying to register non-static key in nf_ct_helper_ext_add
>
> tree:      net
> URL:       https://kernel.googlesource.com/pub/scm/linux/kernel/git/netde=
v/net.git
> base:      229a3df3965f65d673a40b89433518812091eee5
> arch:      amd64
> compiler:  Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
> config:    https://ci.syzbot.org/builds/ac38eb7b-80da-4211-9d9f-aff64c934=
cfe/config
> syz repro: https://ci.syzbot.org/findings/10737bbe-8ad3-46bd-b701-be3b829=
48430/syz_repro
>
> INFO: trying to register non-static key.
> The code is fine but needs lockdep annotation, or maybe
> you didn't initialize this object before use?
> turning off the locking correctness validator.
> CPU: 0 UID: 0 PID: 5897 Comm: syz.0.17 Not tainted syzkaller #0 PREEMPT(f=
ull)
> Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.=
16.2-1 04/01/2014
> Call Trace:
>  <TASK>
>  dump_stack_lvl+0xe8/0x150 lib/dump_stack.c:120
>  assign_lock_key+0x133/0x150 kernel/locking/lockdep.c:1028
>  register_lock_class+0xcc/0x2e0 kernel/locking/lockdep.c:1343
>  __lock_acquire+0x10c/0x2de0 kernel/locking/lockdep.c:5162
>  lock_acquire+0x115/0x350 kernel/locking/lockdep.c:5942
>  __raw_spin_lock_bh include/linux/spinlock_api_smp.h:182 [inline]
>  _raw_spin_lock_bh+0x36/0x50 kernel/locking/spinlock.c:205
>  spin_lock_bh include/linux/spinlock.h:353 [inline]
>  nf_ct_helper_ext_add+0x23/0xb0 net/netfilter/nf_conntrack_helper.c:187
>  xt_ct_set_helper net/netfilter/xt_CT.c:94 [inline]
>  xt_ct_tg_check+0x5d6/0xa00 net/netfilter/xt_CT.c:204
>  xt_ct_tg_check_v0+0x191/0x2c0 net/netfilter/xt_CT.c:251
>  xt_checkentry_target net/netfilter/x_tables.c:1115 [inline]
>  xt_check_target+0x619/0xca0 net/netfilter/x_tables.c:1138
>  check_target net/ipv4/netfilter/ip_tables.c:511 [inline]
>  find_check_entry net/ipv4/netfilter/ip_tables.c:553 [inline]
>  translate_table+0x17a1/0x1f70 net/ipv4/netfilter/ip_tables.c:717
>  do_replace net/ipv4/netfilter/ip_tables.c:1136 [inline]
>  do_ipt_set_ctl+0xa53/0xe20 net/ipv4/netfilter/ip_tables.c:1635
>  nf_setsockopt+0x26f/0x290 net/netfilter/nf_sockopt.c:101
>  do_sock_setsockopt+0x17c/0x1b0 net/socket.c:2399
>  __sys_setsockopt net/socket.c:2424 [inline]
>  __do_sys_setsockopt net/socket.c:2430 [inline]
>  __se_sys_setsockopt net/socket.c:2427 [inline]
>  __x64_sys_setsockopt+0x13d/0x1b0 net/socket.c:2427
>  do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
>  do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
>  entry_SYSCALL_64_after_hwframe+0x77/0x7f
> RIP: 0033:0x7f0941da9b59
> Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 48 89 f8 48 89 f=
7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff=
 ff 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
> RSP: 002b:00007f0942d26028 EFLAGS: 00000246 ORIG_RAX: 0000000000000036
> RAX: ffffffffffffffda RBX: 00007f0942035fa0 RCX: 00007f0941da9b59
> RDX: 0000000000000040 RSI: 0000000000000000 RDI: 0000000000000003
> RBP: 00007f0941e3a18b R08: 0000000000000248 R09: 0000000000000000
> R10: 0000200000000080 R11: 0000000000000246 R12: 0000000000000000
> R13: 00007f0942036038 R14: 00007f0942035fa0 R15: 00007ffe2b8be498
>  </TASK>
> BUG: sleeping function called from invalid context at ./include/linux/sch=
ed/mm.h:322
> in_atomic(): 1, irqs_disabled(): 0, non_block: 0, pid: 5897, name: syz.0.=
17
> preempt_count: 201, expected: 0
> RCU nest depth: 0, expected: 0
> INFO: lockdep is turned off.
> Preemption disabled at:
> [<0000000000000000>] 0x0
> CPU: 0 UID: 0 PID: 5897 Comm: syz.0.17 Not tainted syzkaller #0 PREEMPT(f=
ull)
> Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.=
16.2-1 04/01/2014
> Call Trace:
>  <TASK>
>  dump_stack_lvl+0xe8/0x150 lib/dump_stack.c:120
>  __might_resched+0x36a/0x4c0 kernel/sched/core.c:9250
>  might_alloc include/linux/sched/mm.h:322 [inline]
>  slab_pre_alloc_hook mm/slub.c:4673 [inline]
>  slab_alloc_node mm/slub.c:5011 [inline]
>  __do_kmalloc_node mm/slub.c:5530 [inline]
>  __kmalloc_node_track_caller_noprof+0xec/0x720 mm/slub.c:5662
>  __do_krealloc mm/slub.c:7075 [inline]
>  krealloc_node_align_noprof+0x19a/0x390 mm/slub.c:7096
>  nf_ct_ext_add+0x1f3/0x4a0 net/netfilter/nf_conntrack_extend.c:126
>  nf_ct_helper_ext_add+0x2f/0xb0 net/netfilter/nf_conntrack_helper.c:188
>  xt_ct_set_helper net/netfilter/xt_CT.c:94 [inline]
>  xt_ct_tg_check+0x5d6/0xa00 net/netfilter/xt_CT.c:204
>  xt_ct_tg_check_v0+0x191/0x2c0 net/netfilter/xt_CT.c:251
>  xt_checkentry_target net/netfilter/x_tables.c:1115 [inline]
>  xt_check_target+0x619/0xca0 net/netfilter/x_tables.c:1138
>  check_target net/ipv4/netfilter/ip_tables.c:511 [inline]
>  find_check_entry net/ipv4/netfilter/ip_tables.c:553 [inline]
>  translate_table+0x17a1/0x1f70 net/ipv4/netfilter/ip_tables.c:717
>  do_replace net/ipv4/netfilter/ip_tables.c:1136 [inline]
>  do_ipt_set_ctl+0xa53/0xe20 net/ipv4/netfilter/ip_tables.c:1635
>  nf_setsockopt+0x26f/0x290 net/netfilter/nf_sockopt.c:101
>  do_sock_setsockopt+0x17c/0x1b0 net/socket.c:2399
>  __sys_setsockopt net/socket.c:2424 [inline]
>  __do_sys_setsockopt net/socket.c:2430 [inline]
>  __se_sys_setsockopt net/socket.c:2427 [inline]
>  __x64_sys_setsockopt+0x13d/0x1b0 net/socket.c:2427
>  do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
>  do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
>  entry_SYSCALL_64_after_hwframe+0x77/0x7f
> RIP: 0033:0x7f0941da9b59
> Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 48 89 f8 48 89 f=
7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff=
 ff 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
> RSP: 002b:00007f0942d26028 EFLAGS: 00000246 ORIG_RAX: 0000000000000036
> RAX: ffffffffffffffda RBX: 00007f0942035fa0 RCX: 00007f0941da9b59
> RDX: 0000000000000040 RSI: 0000000000000000 RDI: 0000000000000003
> RBP: 00007f0941e3a18b R08: 0000000000000248 R09: 0000000000000000
> R10: 0000200000000080 R11: 0000000000000246 R12: 0000000000000000
> R13: 00007f0942036038 R14: 00007f0942035fa0 R15: 00007ffe2b8be498
>  </TASK>
> ip_tables: iptables: counters copy to user failed while replacing table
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
> --
> You received this message because you are subscribed to the Google Groups=
 "syzkaller-bugs" group.
> To unsubscribe from this group and stop receiving emails from it, send an=
 email to syzkaller-bugs+unsubscribe@googlegroups.com.
> To view this discussion visit https://groups.google.com/d/msgid/syzkaller=
-bugs/6b16d881.7375a9b9.1d867b.110d.GAE%40google.com.



--=20
=E2=B2=A0=E2=B2=9F=E2=B2=93=E2=B2=99=E2=B2=8F=E2=B2=9B =E2=B2=84=E2=B2=89=
=E2=B2=B1=E2=B2=A3=E2=B2=85=E2=B2=93=E2=B2=9F=E2=B2=A5 - Pimyn Girgis
Software Engineer
Kernel Dynamic Analysis
pimyn@google.com
