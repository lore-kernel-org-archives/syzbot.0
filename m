Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796719426;
	b=LskysAxiS2h480l1nBJjxki8FqlKeTjcoHK4GqjgyOtAqvOmmUlPDShxbheXpkSPlpKD
	 U6IRXKxRm85bx2saOfxr4qSxIWlmFccoduhlFGkipTmbcfxaPwNHQsVAiWOZdRf6N188H
	 +3dG8xuhvFZmowyAFQo0PCk2b5tQnQZjJWMsrEZvKOap+h25VVVymSpYKs6XFZeW2jF6I
	 dgjHqGesRbQ3sSUb0DvmKCV6kCCoP1GOMUFT8NtGRz5/hJ3qFPoSKv1M00rCPkSVWTNru
	 Dy0t6qwzJcWKB/Z6ei8AQoDOKk7bOVmG4PZK+m2e5WChLXtz+zJU88owTYQUgk92pjw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796719426;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Is7iS3iOCHZSfmLOleOLPn4O+BOkOJcvzfAw+zbCOIA=;
	b=lqlnpBn6r1ppXZUBNkcwFmY+6dHS6ZkMvrDwaoX9OushHnbFKufdQp4/RJl/wWv13uJj
	 U1zI8kVO+4HscBhHnwCVjcJwsRGPBOaozXg2uKCnxRuzQuB49DWP10iNxvIZVtuIYG8Co
	 SotpPFXcxozqa7JqO0TF3tE9H3fs432OJWhaPEJd8+W8hDM+l8/hDKd3x/BjKF686u1r5
	 wJ3mt1GgHCgACR3mvtFDmwSRG6WZPtPgbe7pg5wz315hMnvCh25NbYDOGxE20IwjDzmPV
	 6069qEffEobTfmuT/h1oOvJ6jlQkR3Dk47R77y8Vlwdxism0y1FErqkpkzHBfA/I+Yw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QV5HLaIT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.43
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com [209.85.161.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D297606A31D
	for <syzbot@lists.linux.dev>; Tue,  8 Dec 2026 08:43:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D297606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QV5HLaIT
Received: by mail-oo1-f43.google.com with SMTP id 006d021491bc7-71b30ed75a1so2394817eaf.0
        for <syzbot@lists.linux.dev>; Tue, 08 Dec 2026 00:43:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796719425; cv=none;
        d=google.com; s=arc-20260327;
        b=T6mc1T2Ko4tqKmCPaxEgppraC7yCRHxLOxX4gCOD00ziz6uB+FIR0dPjQziPh8iivf
         Rz1ZvNuiIz2BRZx0M0pWodgLNWQ2BRcXMieJn1trQklLf0x2jfV+aC51JzRvZCJC9CSz
         WauBe1L/PGDtiSQ4R01IrvQaccQDcYH3042jfF1vlCcEb9P/2lCsLfqy6VaP2hT6VgM4
         bgB+km0c6WJs7DWPjfKltTX4VCRM2jtCmlKPm1qdm9RGMwHs0yRMXUlxvyi2WHIzow0R
         VD4D71tXFbiiVjaQDhOHnuyxBBMTnmdZXaoKlcTeUx4okcJQq8lGkCHMpwykQjG56qwZ
         C6uw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Is7iS3iOCHZSfmLOleOLPn4O+BOkOJcvzfAw+zbCOIA=;
        fh=nORFnrHGrQaFTvUjgQ7TX7vmh+roNTO7+TpZofDE8lk=;
        b=i6t3eeCj+jRVRU2rYpRcpp6SEXFi6Ew6f64LKNPLHnokC+KIdIhCzfrR0U/WIrA/RL
         xpZS/wR1wFZxRKHceYHymtZTFZOzkHgcsdfBgCzmvscRi9MM+QXpnMx3x+ToSnU0e/+V
         cjV3GZ/qu5elwirwflqXmPRk3tsuUvkYev/8I0Yd886HIwsHNJDqOM7IYLh9AZOajLBg
         d1ITFwlzRl+ksI4iecSA5Zs8tRqvzGdF6ZBOp2Uj6C9f4LZ6LTakeboPxt7uonWBge6A
         73RY2Q3gbJY5wA1H99jAq05R/cHBDUiiFRpc0HfhUnzZoM03PodLTk46rfWKJFzn8Odd
         ttcg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796719425; x=1797324225; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Is7iS3iOCHZSfmLOleOLPn4O+BOkOJcvzfAw+zbCOIA=;
        b=QV5HLaITA6oLXZYT4iwW1wFOE9iWrTddFcS0quRL9IuAHoVu3NVtdUO+fQb6G2diaG
         9V9nGNZcv7nmcqPK+tXNfLV6X6QR8i5K7fg93N1fRVQPZIayFoAGBN9NeRedtdrsOkzq
         DXoir5n13zFrZQgRUnL7n0WD2cHSoK66b6GyF8CPNWW/OD/fSPGNGOwkOxT8VlYR7fi9
         QHF/2ZAYlHsDuy4Vpnljap0akCBv017N5W5zl0iadHheyqKXDhi8jTM3vSlA3zzmJ4ab
         0LzgRVif1tkM0/otcERzboApoTYtxvQ+QYEtUjJ45DMOBuYMz0cNslr/Y5jHJllCcMca
         ft/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796719425; x=1797324225;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Is7iS3iOCHZSfmLOleOLPn4O+BOkOJcvzfAw+zbCOIA=;
        b=BQUeIT6mzFTQneAANDMavuZkVOLgRAQEgtLGjoifmSUFF3D1XyJaftg2UQyYemQtl3
         hvJd73EvPsdThcDk4OoZ1RSKOswVU0sMnF/wMBT+WV8ze62J8fu/793n2qXHUwVChMJ1
         uqzzopyhFPi/2n8a5b/beIosV7JJIKmAUwrvd/v64EV0sH8zF7IvpP2iPxyoRDOPPquT
         fviMPml1ZdR048xz3Cz0FbrOK2HhgoAX5qigmXm6uiY7/ydXKYW7mjstuW1Ny2uBOs2d
         lP6rCTMB1tWARelCNlOsGLb/50cYgi0pTP9MK/E79UVaoD07NK5g4E6gWO1hamXUnQDM
         5L3A==
X-Forwarded-Encrypted: i=1; AL+hErHPzl0GWRB4Ko1EXAhsABJHTSwpwUUB2H8+Q7WzRu8ir/M2DshGOYPdihNmPkLj42bHnEDNk3E=@lists.linux.dev
X-Gm-Message-State: APuU4Z9hQWJLgkqjCAgdra3vptmzK39ECW6hWtGUGVJksnxAKIwBO7Sj
	lJ+v8OZCCXHaRLvoub9TJzU+wszQY66ZQME6OTEiAul5Dv/Nv5MR2vkmavEW5OC3RMl5Giqnf1i
	erU0G7915UHrrf8fAFd87BHZCI95Ij3WeYMNCkjz9
X-Gm-Gg: AZFdTZdhrvYguQE1SjfIJEyq92UcvJL8gnij10F4qReTSnkRUOWAO2JQQwJQhk+BPOR
	dAOZQWDeK56/0RpUTUuwLaPHS9+zChdixomqg8UgKgqsmXYtMM6xSups0b6rOJaQjx4Olie9f10
	m9rCLY6i5oCzf4iGkjyKZPet1xj9LKRyVlYo+PP1r9T6N8piFRMIrV9umUHqyzyAnysp7vF6Myr
	oZ+DIXztnoRV463BOXAx1geJcUPMMp9/aw3NnMCjINSoGBRH+p43kpkCVmh7Me/X3W3k6ZDUPyY
	Xg3wXrUFJ0uM+2E1l9shwOJ/wxDWM9BuDSK7z/y4sOyM6otDUX4aMWK/ktngwxGA7sVAMuiLckk
	R44Bh9dkZYkQYln2ofhJ5TEkYqTOl0OcZWXEEKXmkPTGkx4+y4wS6ucHM2Y7V8OysjQSsF4sm3D
	fGOLRgemVGWL91eBrqQ+Vl+mdR+wTSfYyQ7x6HO5lj95Auid8IH94ELfVm2Rt+0ojCaMbLMxNPb
	M81aA7Es6mdyk0OX7m5XtMo9A9Ogg==
X-Received: by 2002:a05:6820:7088:10b0:71b:dcf:6a4b with SMTP id
 006d021491bc7-71bf22d340emr7281896eaf.90.1796719424348; Tue, 08 Dec 2026
 00:43:44 -0800 (PST)
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <6b173388.9c46674e.1eb20d.0004.GAE@google.com>
In-Reply-To: <6b173388.9c46674e.1eb20d.0004.GAE@google.com>
From: Aleksandr Nogikh <nogikh@google.com>
Date: Tue, 8 Dec 2026 09:43:22 +0100
X-Gm-Features: Aa3M54oWeb6nFzukcsNEvMTpn496nBoJyzDtA2ExdCHjdgtzjkudUwKMKcGR1zI
Message-ID: <CANp29Y6QE7ohwmHtrApa9QMRw3jUwDD1YGh9hi=-xGs1RYmXMQ@mail.gmail.com>
Subject: Re: [moderation/CI] Re: fs: return ERR_PTR() from iget_locked() and friends
To: syzbot ci <syzbot+ci9cb43cca82e29e68@syzkaller.appspotmail.com>
Cc: syzkaller-upstream-moderation@googlegroups.com, syzbot@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

#syz upstream

On Mon, Dec 7, 2026 at 11:30=E2=80=AFPM syzbot ci
<syzbot+ci9cb43cca82e29e68@syzkaller.appspotmail.com> wrote:
>
> syzbot ci has tested the following series
>
> [v1] fs: return ERR_PTR() from iget_locked() and friends
> https://lore.kernel.org/all/cover.1796132090.git.info@massivetech.ru
> * [PATCH 1/3] fuse: return ERR_PTR() from fuse_iget()
> * [PATCH 2/3] hfs: return ERR_PTR() from hfs_iget()
> * [PATCH 3/3] fs: return ERR_PTR() from iget_locked() and friends
>
> and found the following issue:
> general protection fault in fuse_fill_super_common
>
> Full report is available here:
> https://ci.syzbot.org/series/ec83714d-a265-4f5b-9208-95c48615c79f
>
> ***
>
> general protection fault in fuse_fill_super_common
>
> tree:      linux-next
> URL:       https://kernel.googlesource.com/pub/scm/linux/kernel/git/next/=
linux-next
> base:      29beb21c21ada7207692b2d69fc58dcd15dab6e9
> arch:      amd64
> compiler:  Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
> config:    https://ci.syzbot.org/builds/1cb576ac-6670-493a-afe5-2bdb2200d=
703/config
> syz repro: https://ci.syzbot.org/findings/b98303b3-4ccd-41a3-95ca-e9db7d5=
fb476/syz_repro
>
> RBP: 00007f4ce903a18b R08: 0000200000000380 R09: 0000000000000000
> R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000000
> R13: 00007f4ce9236038 R14: 00007f4ce9235fa0 R15: 00007fff90ed6868
>  </TASK>
> Oops: general protection fault, probably for non-canonical address 0xdfff=
fc0000000087: 0000 [#1] SMP KASAN PTI
> KASAN: null-ptr-deref in range [0x0000000000000438-0x000000000000043f]
> CPU: 1 UID: 0 PID: 5989 Comm: syz.0.54 Not tainted syzkaller #0 PREEMPT(f=
ull)
> Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.=
16.2-1 04/01/2014
> RIP: 0010:fuse_get_root_inode fs/fuse/inode.c:1120 [inline]
> RIP: 0010:fuse_fill_super_common+0xae4/0x11c0 fs/fuse/inode.c:1900
> Code: 4c 89 f9 45 31 c0 45 31 c9 6a 00 e8 96 9d ff ff 48 83 c4 08 48 89 c=
3 48 85 c0 74 5b 48 8d bb 48 04 00 00 48 89 f8 48 c1 e8 03 <42> 80 3c 20 00=
 74 05 e8 80 fc cd fe 48 ff 8b 48 04 00 00 48 b8 f8
> RSP: 0018:ffffc9000397fa80 EFLAGS: 00010207
> RAX: 0000000000000087 RBX: fffffffffffffff4 RCX: 0000000000000000
> RDX: 0000000000000006 RSI: ffffffff8e8d2a8a RDI: 000000000000043c
> RBP: ffffc9000397fbd8 R08: ffffffff91dfbbbf R09: 1ffffffff23bf777
> R10: dffffc0000000000 R11: fffffbfff23bf778 R12: dffffc0000000000
> R13: 1ffff1102cf7789d R14: 1ffff9200072ff5c R15: ffffc9000397fb00
> FS:  00007f4ce9ed66c0(0000) GS:ffff8882a756a000(0000) knlGS:0000000000000=
000
> CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
> CR2: 0000200000001000 CR3: 00000001af30e000 CR4: 00000000000006f0
> Call Trace:
>  <TASK>
>  fuse_fill_super+0x98/0x120 fs/fuse/inode.c:1952
>  get_tree_super fs/super.c:1548 [inline]
>  get_tree_nodev+0xbe/0x150 fs/super.c:1568
>  fuse_get_tree+0x29d/0x3b0 fs/fuse/inode.c:2025
>  vfs_get_tree+0x92/0x2a0 fs/super.c:2171
>  fc_mount fs/namespace.c:1300 [inline]
>  do_new_mount_fc fs/namespace.c:4067 [inline]
>  do_new_mount+0x325/0xb00 fs/namespace.c:4143
>  do_mount fs/namespace.c:4507 [inline]
>  __do_sys_mount fs/namespace.c:4734 [inline]
>  __se_sys_mount+0x31d/0x420 fs/namespace.c:4711
>  do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
>  do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
>  entry_SYSCALL_64_after_hwframe+0x77/0x7f
> RIP: 0033:0x00007f4ce8fa9b59
> Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 48 89 f8 48 89 f=
7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff=
 ff 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
> RSP: 002b:00007f4ce9ed6028 EFLAGS: 00000246 ORIG_RAX: 00000000000000a5
> RAX: ffffffffffffffda RBX: 00007f4ce9235fa0 RCX: 00007f4ce8fa9b59
> RDX: 0000200000000340 RSI: 0000200000000300 RDI: 0000000000000000
> RBP: 00007f4ce903a18b R08: 0000200000000380 R09: 0000000000000000
> R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000000
> R13: 00007f4ce9236038 R14: 00007f4ce9235fa0 R15: 00007fff90ed6868
>  </TASK>
> Modules linked in:
> ---[ end trace 0000000000000000 ]---
> RIP: 0010:fuse_get_root_inode fs/fuse/inode.c:1120 [inline]
> RIP: 0010:fuse_fill_super_common+0xae4/0x11c0 fs/fuse/inode.c:1900
> Code: 4c 89 f9 45 31 c0 45 31 c9 6a 00 e8 96 9d ff ff 48 83 c4 08 48 89 c=
3 48 85 c0 74 5b 48 8d bb 48 04 00 00 48 89 f8 48 c1 e8 03 <42> 80 3c 20 00=
 74 05 e8 80 fc cd fe 48 ff 8b 48 04 00 00 48 b8 f8
> RSP: 0018:ffffc9000397fa80 EFLAGS: 00010207
> RAX: 0000000000000087 RBX: fffffffffffffff4 RCX: 0000000000000000
> RDX: 0000000000000006 RSI: ffffffff8e8d2a8a RDI: 000000000000043c
> RBP: ffffc9000397fbd8 R08: ffffffff91dfbbbf R09: 1ffffffff23bf777
> R10: dffffc0000000000 R11: fffffbfff23bf778 R12: dffffc0000000000
> R13: 1ffff1102cf7789d R14: 1ffff9200072ff5c R15: ffffc9000397fb00
> FS:  00007f4ce9ed66c0(0000) GS:ffff8882a756a000(0000) knlGS:0000000000000=
000
> CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
> CR2: 00007f852e1193b0 CR3: 00000001af30e000 CR4: 00000000000006f0
> ----------------
> Code disassembly (best guess):
>    0:   4c 89 f9                mov    %r15,%rcx
>    3:   45 31 c0                xor    %r8d,%r8d
>    6:   45 31 c9                xor    %r9d,%r9d
>    9:   6a 00                   push   $0x0
>    b:   e8 96 9d ff ff          call   0xffff9da6
>   10:   48 83 c4 08             add    $0x8,%rsp
>   14:   48 89 c3                mov    %rax,%rbx
>   17:   48 85 c0                test   %rax,%rax
>   1a:   74 5b                   je     0x77
>   1c:   48 8d bb 48 04 00 00    lea    0x448(%rbx),%rdi
>   23:   48 89 f8                mov    %rdi,%rax
>   26:   48 c1 e8 03             shr    $0x3,%rax
> * 2a:   42 80 3c 20 00          cmpb   $0x0,(%rax,%r12,1) <-- trapping in=
struction
>   2f:   74 05                   je     0x36
>   31:   e8 80 fc cd fe          call   0xfecdfcb6
>   36:   48 ff 8b 48 04 00 00    decq   0x448(%rbx)
>   3d:   48                      rex.W
>   3e:   b8                      .byte 0xb8
>   3f:   f8                      clc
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
> [adilger.kernel@dilger.ca agruenba@redhat.com al@alarsen.net alison.schof=
ield@intel.com almaz.alexandrovich@paragon-software.com amarkuze@redhat.com=
 amir73il@gmail.com anna@kernel.org anton.ivanov@cambridgegreys.com asmadeu=
s@codewreck.org bharathsm@microsoft.com brauner@kernel.org ceph-devel@vger.=
kernel.org cgroups@vger.kernel.org chao@kernel.org chengzhihao1@huawei.com =
coda@cs.cmu.edu codalist@coda.cs.cmu.edu code@tyhicks.com corbet@lwn.net da=
ve.jiang@intel.com devel@lists.orangefs.org dhavale@google.com dhowells@red=
hat.com djbw@kernel.org dlemoal@kernel.org driver-core@lists.linux.dev dste=
rba@suse.com dwmw2@infradead.org ecryptfs@vger.kernel.org ericvh@kernel.org=
 frank.li@vivo.com fuse-devel@lists.linux.dev gfs2@lists.linux.dev glaubitz=
@physik.fu-berlin.de gregkh@linuxfoundation.org guochunhai@vivo.com hannes@=
cmpxchg.org heming.zhao@suse.com hongbohbli@tencent.com hubcap@omnibond.com=
 hyc.lee@gmail.com idryomov@gmail.com info@massivetech.ru jack@suse.cz jaeg=
euk@kernel.org jaharkes@cs.cmu.edu jefflexu@163.com jfs-discussion@lists.so=
urceforge.net jkoolstra@xs4all.nl]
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
-upstream-moderation/6b173388.9c46674e.1eb20d.0004.GAE%40google.com.
