Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796647097;
	b=qus5KFBdmsmZfWJFn+z6UAKkYBWK17fpOfd5fgBLenPo+gf44pSVKZ2v35l0qkF95psZ
	 K/AcXp2zswbI32Rbe+CddfskVAWxtn++YbHNoVczK6ulIgYREa0xcX83c/2QXU6qmKTqg
	 PaUmrdWH+X2nc3qjfet/BWjNkZB3RRW6HALOBzTrpr4Mna7eVtbkH7Nvg7Nu+227pz294
	 2gazbs29NM1JdKScG69nHsYyDH3146dQzg1CMFMqC0Ho1lPd41wmzaYIvlFSw/L2auoJ3
	 e9pLDv1Z8/3YnSb1S99QpfFdkqc8a79pRVRzp2I2jT0x4QeUHxROVq/udrukartJX8A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647097;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=R3p14mYRuZ/J1tmHMdWcCzqN9cEtKAkbJSCE1W48DrA=;
	b=rKbVe0A9+9CzIzZFNyovxKNy82L08nKvIYA/bCJFgZiQ0LA08qEopMQbofddLsmIvg5w
	 nCbPiu2qmDctZJlppemuKQzfcEF3Qsyl8GYKZoSKNt0+giPLZYpsXk5SZ98Er1qePL7zd
	 sKW2sEMgr2e8hTWD+eOsNtUi9OD6H6z6OYB7BFfVVOaJ5NeXsJgXkdc3yl5bzlPKlLbo5
	 xbUTi4xsP5eLNeUlUny29H4iNdY+1MN/etdr45qkn5rI9THC/p/f61HMZdSokeCUtfyiN
	 cBGeYsP+vKScYHqy6ap+L22uceaug8yd7avwlEmDdT7XiSLsiXGTAWZpdwJWa8qwm8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="CZgQs7/6";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48057606A31F
	for <syzbot@lists.linux.dev>; Mon,  7 Dec 2026 12:38:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48057606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CZgQs7/6
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-5366ae57896so30579081cf.3
        for <syzbot@lists.linux.dev>; Mon, 07 Dec 2026 04:38:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796647096; cv=none;
        d=google.com; s=arc-20260327;
        b=I6KKE2mo0OibpXPZw1+R/smDjL4g8xbelaQZLgbQBGFT509i0KulqpFvoum4DjOYWL
         qK3G/iJnwEJ3HhfzcJl21F4dk123JKx+6WnqlZPS/H8VTgZHCb38bGwkB65iYROPrw30
         qM12mpsZMPSGSgMpTUSNKfEyn2hxAtLQJ08xe8PabEJkpgmAoHjfv0nISltpx7q/mmCm
         Ef1lxPdizoSWgkndWqcpHAPPRd9BmDzK6csT30vS54CS8jPo2wyo1jyguVjXi+rxUV58
         7apbBv3ajiyiRwhNb56Zcz5JG/rZYQki3ddaXA1q4mb6P8SAEwAQweJwD1zsCb9xJfX3
         mUUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=R3p14mYRuZ/J1tmHMdWcCzqN9cEtKAkbJSCE1W48DrA=;
        fh=ajM85pgRPPymmdGKasCCodf7sbNC23ABEk/VhUizvp0=;
        b=NXjdBibkld8SDW9g030v/dGUFy0nQ1GSCaBWIo5IWxLxNGveWtbavFFmKrkc/59QZL
         w011ij6jdlQoZOyXMIzxdLDcbS5JuJrtdeSss55efdUvVY5L1mzpsgBKKibBz4ciUn1I
         rcEAtV2r7bJto47DERXYu2BWTuo8HHHIRFvjlifErf3+ipceYQA2Uf31LO7WcpHerEjS
         scKMs8M0gTNCKJ3fpNvq9b2gsp9TvBn65Cy7aP6DKLBIppziuFVUp4eD1v8VV1KDxZ8p
         h75beQnVs4wwhW7HUJTWHg5PWh1zB8OdSVYMKseHnt34HmfnQrG4cdVTUOom4pQz91wJ
         2gYQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796647096; x=1797251896; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=R3p14mYRuZ/J1tmHMdWcCzqN9cEtKAkbJSCE1W48DrA=;
        b=CZgQs7/6R4h8yKiHGlzaonNM+Ewn4QMxdXQ7ozOJr9LXVBvKYOduLNJf6tYoM68Aku
         VMKqFlFvPpS9UuSWWyR/F16hGpD1d/3L6PRr33x8ISuomhx13PqSTXfvNnjvkpjSdd30
         x/144qXRe4EcPnOVkwzUkGkisTCd35slwc99WU4wMH9BS5VYCQm3kHSbk0bs1lAb8V9H
         nJ6Pc7z0BG+grUzTWtj4SA2oxklQWZaRZIyFm+mrlJr7VzVcKI+63Pp7hBNhp41D5cmv
         8STX8fHZqs4nEQUBJN9QrpLU8HkK4OhwULWHr/im8Pscxw7QgsU1vxqbxp3Jt+m4gepK
         r+qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796647096; x=1797251896;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R3p14mYRuZ/J1tmHMdWcCzqN9cEtKAkbJSCE1W48DrA=;
        b=vwhzj2NzAEVZ+dAmkER8JTOhmqBXTvJE3Iy81LQMAgLLgMgymlzobi4UCEDE+VvrA2
         boyt1Lihzm/iLuiV+cnH+ZrkWd7bEaMIA2XMPSNI0SnHMmylTCQ50bLkVlqZAqJd7IMc
         c5KboJIXE7/km2B8Nke1JcGHQvE/UeTNZWbejFKuIgeEIPONTubkrzV/PVelRa0PFTPK
         4WT3wZGF7fuXGbskG3HF0IKjwFfXX/bqYgL8IeL0it6Hd/3ZXARQ3Jk4uxXmc7rtNuZC
         dJWfTwfYwGPkpWIuthu7ut8p0T05f0nrCB1iy0yDjebKewRFsxnDmjRS5BPjSW04YBtu
         EwRg==
X-Forwarded-Encrypted: i=1; AL+hErFqWMIRLi4ezi4mEZIjh07OOvnD4qFbLbhRQMIr7dE86NjDgYIYRWNrIQtTFX1Kn1mPjitOrYI=@lists.linux.dev
X-Gm-Message-State: APuU4Z/krnU06R/hrtQ9tfEUA02zwwwQR2+BLYn24WYE9xxIX336dgad
	abkFFgroxVaFklnvVfaixAae/Ch6i1992NwAWvKHD8MloYWqAvXVn9FgcZ5XpKXE1FxX3t+v3M9
	4lJaJjqZMDLOvCDTTqyVCho60lZKXmU8JI0/zux1e
X-Gm-Gg: AZFdTZeS64QM6pzA68ykdKvswP62/YzXnzxf4pb2Cvcibq5gk0qQOze9MFRTw3mvoso
	vtOLsjx68N1G0yFMhGOrwd7Dz/hrk7FoK2SehECq3dgFDmFv0OUL2Mt7dDp+HreYKs0boxCBdRP
	Jm7wq6yZ7yuuIPJ27i/yD2f9RE4Jg3v24BsYAS9+/0rVx8T3KhlpwNG3VsG+xM40wBPbS/fUXI4
	BBG45k9K2tle95I1sZggn//2aR4XqsruNUoXheWbmm/pRj3wb54i1KsTXWn7QdE9wemOuaAnkaH
	36sonkOlEhkMcQUZtjv7zYl9mDaGRuDgQIUtxlJFpybYlv/0yal3JYjqeFS415SX37K/brcctA6
	SGFIMn4zH2NZUfz3GhUgZpSmf5NNesMkZ3xgYsncl5Y25V35c4AQPOPCT9mfPGGrLbontD2PmYA
	cq2RV3RgMI22H+iMBdnV3SU/QnoN+kaGyM2CwqvPq1YpOZ
X-Received: by 2002:a05:622a:5c14:b0:535:cc6:659 with SMTP id
 d75a77b69052e-55e38974be6mr137403321cf.37.1796647095507; Mon, 07 Dec 2026
 04:38:15 -0800 (PST)
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <6b16a86a.8e7d6985.3a952.015c.GAE@google.com>
In-Reply-To: <6b16a86a.8e7d6985.3a952.015c.GAE@google.com>
From: Pimyn Girgis <pimyn@google.com>
Date: Mon, 7 Dec 2026 13:38:03 +0100
X-Gm-Features: Aa3M54pwXCrGBuJh9l5Qd-Z1CASpQxTQsHyNTpsazWJERCJ9yumitmeJWS8K7Ig
Message-ID: <CAJWNTGx64rQVOX-6NH=Y16BkyJcrFxbYjbM8=ba-qH-WP22+_g@mail.gmail.com>
Subject: Re: [moderation/CI] Re: net/sched: cls_u32: fix hnode UAF in u32_change
To: syzbot ci <syzbot+ci79884b31814af1c0@syzkaller.appspotmail.com>
Cc: syzkaller-upstream-moderation@googlegroups.com, syzbot@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

#syz upstream


On Mon, Dec 7, 2026 at 1:37=E2=80=AFPM syzbot ci
<syzbot+ci79884b31814af1c0@syzkaller.appspotmail.com> wrote:
>
> syzbot ci has tested the following series
>
> [v1] net/sched: cls_u32: fix hnode UAF in u32_change
> https://lore.kernel.org/all/20261201075058.64049-1-alex000young@gmail.com
> * [PATCH net] net/sched: cls_u32: fix hnode UAF in u32_change
>
> and found the following issue:
> WARNING: refcount bug in u32_change
>
> Full report is available here:
> https://ci.syzbot.org/series/1b653b63-c59b-4f41-9eb9-1fcdd4fb1cc4
>
> ***
>
> WARNING: refcount bug in u32_change
>
> tree:      net
> URL:       https://kernel.googlesource.com/pub/scm/linux/kernel/git/netde=
v/net.git
> base:      229a3df3965f65d673a40b89433518812091eee5
> arch:      amd64
> compiler:  Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
> config:    https://ci.syzbot.org/builds/83abc2fb-6cd9-45ff-9b1e-8a87d34f7=
326/config
> syz repro: https://ci.syzbot.org/findings/d85e6c64-1a47-4938-b47f-50940da=
b463b/syz_repro
>
> ------------[ cut here ]------------
> refcount_t: decrement hit 0; leaking memory.
> WARNING: lib/refcount.c:40 at refcount_warn_saturate+0x82/0x110 lib/refco=
unt.c:40, CPU#0: syz.1.18/5850
> Modules linked in:
> CPU: 0 UID: 0 PID: 5850 Comm: syz.1.18 Not tainted syzkaller #0 PREEMPT(f=
ull)
> Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.=
16.2-1 04/01/2014
> RIP: 0010:refcount_warn_saturate+0x82/0x110 lib/refcount.c:40
> Code: 30 83 fb 01 75 48 e8 cd 4d d7 fc 48 8d 3d 16 69 d7 0c 67 48 0f b9 3=
a eb 46 83 fb 04 75 26 e8 b5 4d d7 fc 48 8d 3d 0e 69 d7 0c <67> 48 0f b9 3a=
 eb 2e e8 a2 4d d7 fc 48 8d 3d 0b 69 d7 0c 67 48 0f
> RSP: 0018:ffffc90003aff0a8 EFLAGS: 00010293
> RAX: ffffffff84f201fb RBX: 0000000000000004 RCX: ffff888170318000
> RDX: 0000000000000000 RSI: ffffffff909a1580 RDI: ffffffff91c96b10
> RBP: ffffc90003aff298 R08: ffff888170318000 R09: 0000000000000005
> R10: 0000000000000004 R11: 0000000000000000 R12: 0000000000000000
> R13: ffff88801345e310 R14: ffff88801345e310 R15: 0000000000000000
> FS:  00007fa907efb6c0(0000) GS:ffff88818bdf2000(0000) knlGS:0000000000000=
000
> CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
> CR2: 00007fa907efaff8 CR3: 000000010dd56000 CR4: 00000000000006f0
> Call Trace:
>  <TASK>
>  u32_change+0x1d79/0x2900 net/sched/cls_u32.c:1240
>  tc_new_tfilter+0x1324/0x1900 net/sched/cls_api.c:2468
>  rtnetlink_rcv_msg+0x802/0xc00 net/core/rtnetlink.c:7169
>  netlink_rcv_skb+0x226/0x4a0 net/netlink/af_netlink.c:2591
>  netlink_unicast_kernel net/netlink/af_netlink.c:1342 [inline]
>  netlink_unicast+0x8ef/0xa80 net/netlink/af_netlink.c:1368
>  netlink_sendmsg+0x7f0/0xb20 net/netlink/af_netlink.c:1927
>  sock_sendmsg_nosec+0x14e/0x190 net/socket.c:800
>  __sock_sendmsg net/socket.c:818 [inline]
>  ____sys_sendmsg+0x49f/0x790 net/socket.c:2713
>  ___sys_sendmsg+0x2f8/0x3d0 net/socket.c:2770
>  __sys_sendmsg net/socket.c:2802 [inline]
>  __do_sys_sendmsg net/socket.c:2807 [inline]
>  __se_sys_sendmsg net/socket.c:2805 [inline]
>  __x64_sys_sendmsg+0x1b1/0x290 net/socket.c:2805
>  do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
>  do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
>  entry_SYSCALL_64_after_hwframe+0x77/0x7f
> RIP: 0033:0x7fa906fa9b59
> Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 48 89 f8 48 89 f=
7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff=
 ff 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
> RSP: 002b:00007fa907efb028 EFLAGS: 00000246 ORIG_RAX: 000000000000002e
> RAX: ffffffffffffffda RBX: 00007fa907235fa0 RCX: 00007fa906fa9b59
> RDX: 0000000000000000 RSI: 0000200000000300 RDI: 0000000000000006
> RBP: 00007fa90703a18b R08: 0000000000000000 R09: 0000000000000000
> R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000000
> R13: 00007fa907236038 R14: 00007fa907235fa0 R15: 00007ffccb7d3178
>  </TASK>
> ----------------
> Code disassembly (best guess):
>    0:   30 83 fb 01 75 48       xor    %al,0x487501fb(%rbx)
>    6:   e8 cd 4d d7 fc          call   0xfcd74dd8
>    b:   48 8d 3d 16 69 d7 0c    lea    0xcd76916(%rip),%rdi        # 0xcd=
76928
>   12:   67 48 0f b9 3a          ud1    (%edx),%rdi
>   17:   eb 46                   jmp    0x5f
>   19:   83 fb 04                cmp    $0x4,%ebx
>   1c:   75 26                   jne    0x44
>   1e:   e8 b5 4d d7 fc          call   0xfcd74dd8
>   23:   48 8d 3d 0e 69 d7 0c    lea    0xcd7690e(%rip),%rdi        # 0xcd=
76938
> * 2a:   67 48 0f b9 3a          ud1    (%edx),%rdi <-- trapping instructi=
on
>   2f:   eb 2e                   jmp    0x5f
>   31:   e8 a2 4d d7 fc          call   0xfcd74dd8
>   36:   48 8d 3d 0b 69 d7 0c    lea    0xcd7690b(%rip),%rdi        # 0xcd=
76948
>   3d:   67                      addr32
>   3e:   48                      rex.W
>   3f:   0f                      .byte 0xf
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
> [alex000young@gmail.com davem@davemloft.net edumazet@kernel.org jhs@mojat=
atu.com jiri@resnulli.us kuba@kernel.org netdev@vger.kernel.org pabeni@redh=
at.com willemb@google.com]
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
-upstream-moderation/6b16a86a.8e7d6985.3a952.015c.GAE%40google.com.



--=20
=E2=B2=A0=E2=B2=9F=E2=B2=93=E2=B2=99=E2=B2=8F=E2=B2=9B =E2=B2=84=E2=B2=89=
=E2=B2=B1=E2=B2=A3=E2=B2=85=E2=B2=93=E2=B2=9F=E2=B2=A5 - Pimyn Girgis
Software Engineer
Kernel Dynamic Analysis
pimyn@google.com
