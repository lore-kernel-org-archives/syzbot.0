Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798111087;
	b=KD4todlpaH8PmzVH//ZMZLkW4ITjSXpuhO9k504OibiipTObYM6ACeyRO8OEA8iaCnGT
	 1tKS2bh6sXzFi0KZQ4JJuUvD3Zjqxt0VeYPI+tVc5XvIFUs21yxHpsGfE1UREncmem2QT
	 bfVHHYI/fYCZ8Zbu21RA7WrrgZxLNrhKH55AB6tx6t6XvhFhAjAhPHt/4SlyEAvopWtOk
	 hoQbGJPLbjSzx/Ws03Chx5vY/+RaC1lUI6HwbqlJ2OxTb1xXo4F5a0FXy044BIJgFQoKv
	 UZPWAFiSEK8sBMLAKFRq1ADKj5jya1gPMZgYqZek4xGWjWqjtJLKet7ISE9xYFHdMUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798111087;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=mhIRl4xnv1zSNDs/isny+bUrFMllqlajok9DMMZ6PKY=;
	b=FwgPx6e7n8Dn7gkawZ2yASUwDo0XwVR0pnubhpCu/9yyOE+3oH0jGeqYSm50OBQgLKqZ
	 Lv+7jfG8vX23knWJsHbIHgkkBwXn7IX6CVHdtLx3QZFKyhzWwLapsWxesgKbhwMQWcXEA
	 eJ4lbjpO1m4JNEwfQ3/oS1EOc3IfFc3EJxfVCH4OBXKqG4iCYHJWjPRv7t2SOf3pFOFhp
	 9WZNRE+NLH7xBo2/dRtxFCsVoriZCkvFEBBpEgp/SBB6RO1N0oJ69ikoEPFvs8HnfwGog
	 PyvZhcW5F9nDvwAUqQlNmjn0nI4kopZRFb8kwHjHPQZq11sJZsuMCl0Jn2C5H6zmikA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gbRfYRi7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39E19606A31A
	for <syzbot@lists.linux.dev>; Thu, 24 Dec 2026 11:18:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39E19606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gbRfYRi7
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-86653b3fa1aso1041611a34.2
        for <syzbot@lists.linux.dev>; Thu, 24 Dec 2026 03:18:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798111086; cv=none;
        d=google.com; s=arc-20260327;
        b=cLFIBRb/jo3osoqGcF5lF32BhNBhC0Wktt/ueDkuJzotenpjyT/pAawywVr4lgPO7c
         JKF99AWk0OEv4WCjhHk8pYB8DobpQMYm4Jt06+n6sky+XwDlzFP9qFrEEyCIPjoLqAEn
         HW6iN/HIaL89bAPZBEXS7N1r3yGpw25N0M6ZG8nPXnnjMm4DywhZcfHR3P3aBed/v9pk
         5/kSIsm6dva9WCJ0VKiBbRqzzSl7ioyt9jkw3jtTBZ7RNUwJKViRXiWksC+DM51jtFJS
         E8PW+g9lRnSIl/dBg825nMnjgsduUf5Zq2jAuoujAW8BgXW5T+XzNQAU2J8eEZ0cENJR
         mUcg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mhIRl4xnv1zSNDs/isny+bUrFMllqlajok9DMMZ6PKY=;
        fh=AIQAtaHmUHP2LRknYjgJOJiA0n7oW3B7tEjOXpjNetw=;
        b=pzQBFbr5bB5/eNGbxBZpDs+Lvt5t7yGeUcMn5WkU02tW0YQFSAy8b75BRrKOnzu7Gq
         sd2YM0I1357Jxmh+5PRS6BksiFoLxlZnPnpA1ixvp5gu6zIyifDTI+2ih5P9CYhgChPx
         Bq5klIzqkiTPMk/+k7IC5Z7J3p2eeLruhYgxWbCrm90rvYLVS9l8VPJ/kq0w7AsjGbkH
         QXrphtnDDIwPVhQPwOuy0TCTW2kimncGK832V2/KE8QgyWbtx2MaGsQ7BvvNsFy3e6Y+
         WCJKsi1Y+mse69vQZqFXqMW0dC540XOeeWEUI7Gvwj81vpI/BHtjA4Vshc1Tc4m4ETIW
         B2zQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798111086; x=1798715886; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mhIRl4xnv1zSNDs/isny+bUrFMllqlajok9DMMZ6PKY=;
        b=gbRfYRi78OttvK38ENL+qSDHLJ3AFouzUnhC/deJTgPeLLZD2L5HQbX2TJSPkZ70sL
         MsuY2QRQxtF0/KQ0nyg9HzYo82aFu7ZkOGv+KQLrg5UwvJAUqbOULctmzyVXkY2d83bp
         GpxvJ2AlDH6GqrcYJa1l+LwOVvMXFFAYlaM/CHfBZ542x8kw+ZvDOGM8H93KSyqS080R
         1skHI/ex/fKiH40KAkLJWax/riXr5v9o3n3ULi6Y9z6G/yd+R2f8rH6rsB3V/rpHgibm
         SEZ8+beNwgZNKm+Q8s2Yr7r+z4FddTEvI5dwhr6hacEoF/eCX0vMq5cPd0YCk3Csnj5R
         NI5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798111086; x=1798715886;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mhIRl4xnv1zSNDs/isny+bUrFMllqlajok9DMMZ6PKY=;
        b=nz79Uj1NCUzuXQczq5Z93aMglXXxehC8s8NBkXaZBo3Pmz/9qsaKbJd831PwWyN3Qf
         nj4AxNM0GYRTgxZFlDPBYFY8SEwZ2l/WH9jCb71B+rq6GhAebL4aiHs+T2yMBxarMarF
         51x+FugVRdTqDHjtGpcn3JktFeszLh0bMddhppvIs6k6PvXPr68LMwCGVyn4EFknNaha
         3L8C2GnqyoIX0DnggNrTqiPHAdnMwMMEHbQ7lo43W+4VKv07ezeSSu0gCbEFHwGTewTH
         Hb2oB6NvB2ZkFhO91POTnH/DjwOPVOpE4qrhWzwHkmrZ4gPkWEcq0FodGbGISYqodNGu
         Z+rg==
X-Forwarded-Encrypted: i=1; AL+hErGF3mwWRwsDrzi3JBNrFrkDmfOTCXm62X0ytLfZ4Xqtp0GdT4j39239STaakaJrCWM6tHevmS0=@lists.linux.dev
X-Gm-Message-State: AB4q+uF11O/qhzxXC4hUngT26N1KK5R6T2aydOX6WzfsNvZBWLwbL+EG
	Rg8D40o5Htfx+NKWQX09tKJLXVzK2pqhUHgx9ra1Sf0HuJWs/YCsvZKWLrN6A6ivtBsX6DXKIHC
	RYRoSBz8aBEYC0kgMe3iAKhTOguhe95iwozfHZFqm
X-Gm-Gg: AZFdTZea4IjU9D5LulsS9NXFRbavdcoNglDZ3ThqTObTbklCi+uCEXEkY9xEdgkAj/M
	7U/rMFriRnG3WEen1/I2741fMwv3NgrCnylAS2/4Rs6z6yEdxXRdzmQqxBkduAF9W1Al0qvw2fE
	sIcxhErOGi+SeJ2vPzRCOc4qJtp8cNc4bx38iGgJvZTC/eyxx01xRAEKW2x+SN5tb+wwIzNsNDI
	bR2TIJTz3rAbMZP+x111e0pZRfEx00xpCqvLMysZAQmvesZqJgKbCq2fTZdY+WSq7wrL/3ElaYo
	nigvVeJdjlAu9m0ocv/Nab5yO0qCNM3t0Ech8MEZoZThHz3q8ZWGmMEjs0dxdj6jsdtoDRXjuIj
	zFRPwcFCJee2hWLVgGxTtG/lCJCZMlEkcUBV4Cw4L3fo2x1Ai8tBcpzez0nTRT4tzZ1P03GUG33
	0AEPR7FEVnWgz9HYYBOLaFA/pZF/kAt5KTlWY7wBMQ8vJ3KUXHUAF7tqttLm6fCRweeB0TC+qGA
	wDpnwShRIcH2ESQyMRNH+bAEJg5E3GQ
X-Received: by 2002:a05:6830:2707:b0:866:723e:356a with SMTP id
 46e09a7af769-8668405f85amr7220975a34.24.1798111085637; Thu, 24 Dec 2026
 03:18:05 -0800 (PST)
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <a948dfc0-cade-4b1a-9c23-cda2d0edb75c@mail.kernel.org>
In-Reply-To: <a948dfc0-cade-4b1a-9c23-cda2d0edb75c@mail.kernel.org>
From: Aleksandr Nogikh <nogikh@google.com>
Date: Thu, 24 Dec 2026 12:17:54 +0100
X-Gm-Features: Aa3M54q8B21pHl2SRBWVBNZFwj__UvNquoHKwLNz_LFpMikMVZBiABFMMgefLZ4
Message-ID: <CANp29Y55XSqF=ynqx-=tjXbYGe7RAwEGOXapPZPeVks4JVaZYQ@mail.gmail.com>
Subject: Re: [PATCH RFC] nilfs2: fix GC inode leak on -EROFS in nilfs_clean_segments()
To: syzbot <syzbot@kernel.org>
Cc: syzkaller-upstream-moderation@googlegroups.com, syzbot@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

#syz reject

Fixes wrong bug, the actual bug is already fixed.

On Wed, Dec 23, 2026 at 12:51=E2=80=AFPM 'syzbot' via
syzkaller-upstream-moderation
<syzkaller-upstream-moderation@googlegroups.com> wrote:
>
> When nilfs_clean_segments() moves GC inodes from nilfs->ns_gc_inodes to
> sci->sc_gc_inodes and later aborts on -EROFS (for example, after a
> filesystem error remounts the filesystem read-only), any unwritten GC
> inodes remain stranded on sci->sc_gc_inodes.
> nilfs_remove_written_gcinodes() only removes inodes with NILFS_I_UPDATED
> set, nilfs_remove_all_gcinodes() in nilfs_ioctl_clean_segments() only
> drains nilfs->ns_gc_inodes, and nilfs_segctor_destroy() frees sci without
> disposing sci->sc_gc_inodes. The leaked GC inodes and their associated
> B-tree node cache inodes stay on sb->s_inodes with non-zero reference
> counts, causing generic_shutdown_super() to report "VFS: Busy inodes afte=
r
> unmount" and trigger a kernel BUG at fs/super.c:733 on unmount.
>
> Add an out_restore label before out_unlock in nilfs_clean_segments() and
> redirect the -EROFS abort to it. Under nilfs_transaction_lock(),
> out_restore splices any remaining entries on sci->sc_gc_inodes back onto
> nilfs->ns_gc_inodes and clears sci->sc_freesegs and sci->sc_nfreesegs
> before falling through to out_unlock. Earlier error paths before sci is
> populated still jump directly to out_unlock, and the normal completion pa=
th
> reaches out_restore after nilfs_discard_segments(). Because its sole
> caller, nilfs_ioctl_clean_segments(), unconditionally calls
> nilfs_remove_all_gcinodes() afterwards, the restored GC inodes have their
> pages truncated, B-tree node caches cleared, and references dropped.
>
> In addition, switch nilfs_remove_written_gcinodes() from test_bit() to
> test_and_clear_bit() for NILFS_I_UPDATED, matching
> nilfs_segctor_drop_written_files(), so written GC inodes remaining in the
> inode cache do not carry a stale flag into a later GC pass. Also add
> WARN_ON(!list_empty(&sci->sc_gc_inodes)) in nilfs_segctor_destroy()
> alongside the existing assertions for sc_segbufs and sc_write_logs.
>
> Fixes: ce5a5ad1a833 ("nilfs2: fix infinite loop in nilfs_clean_segments()=
")
>
> Fixes: ce5a5ad1a833 ("nilfs2: fix infinite loop in nilfs_clean_segments()=
")
> Assisted-by: Gemini:gemini-helium Gemini:gemini-4-carbon Gemini:gemini-3.=
8-flash syzbot
> Reported-by: syzbot+6508730ec3fb731306df@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3D6508730ec3fb731306df
> Link: https://syzkaller.appspot.com/ai_job?id=3Dd55bbd1e-a12b-48d4-bd2b-9=
60552e38e2a
> To: "Ryusuke Konishi" <konishi.ryusuke@gmail.com>
> To: <linux-nilfs@vger.kernel.org>
> To: "Viacheslav Dubeyko" <slava@dubeyko.com>
> To: "Joshua Crofts" <joshua.crofts1@gmail.com>
>
> ---
> diff --git a/fs/nilfs2/segment.c b/fs/nilfs2/segment.c
> index af0c35604..2adbdb01d 100644
> --- a/fs/nilfs2/segment.c
> +++ b/fs/nilfs2/segment.c
> @@ -2502,7 +2502,7 @@ nilfs_remove_written_gcinodes(struct the_nilfs *nil=
fs, struct list_head *head)
>         struct nilfs_inode_info *ii, *n;
>
>         list_for_each_entry_safe(ii, n, head, i_dirty) {
> -               if (!test_bit(NILFS_I_UPDATED, &ii->i_state))
> +               if (!test_and_clear_bit(NILFS_I_UPDATED, &ii->i_state))
>                         continue;
>                 list_del_init(&ii->i_dirty);
>                 truncate_inode_pages(&ii->vfs_inode.i_data, 0);
> @@ -2569,7 +2569,7 @@ int nilfs_clean_segments(struct super_block *sb, st=
ruct nilfs_argv *argv,
>                 nilfs_warn(sb, "error %d cleaning segments", err);
>
>                 if (unlikely(err =3D=3D -EROFS))
> -                       goto out_unlock;
> +                       goto out_restore;
>
>                 set_current_state(TASK_INTERRUPTIBLE);
>                 schedule_timeout(sci->sc_interval);
> @@ -2585,9 +2585,11 @@ int nilfs_clean_segments(struct super_block *sb, s=
truct nilfs_argv *argv,
>                 }
>         }
>
> - out_unlock:
> + out_restore:
> +       list_splice_tail_init(&sci->sc_gc_inodes, &nilfs->ns_gc_inodes);
>         sci->sc_freesegs =3D NULL;
>         sci->sc_nfreesegs =3D 0;
> + out_unlock:
>         nilfs_mdt_clear_shadow_map(nilfs->ns_dat);
>   bail_unlock:
>         nilfs_transaction_unlock(sb);
> @@ -2840,6 +2842,7 @@ static void nilfs_segctor_destroy(struct nilfs_sc_i=
nfo *sci)
>
>         WARN_ON(!list_empty(&sci->sc_segbufs));
>         WARN_ON(!list_empty(&sci->sc_write_logs));
> +       WARN_ON(!list_empty(&sci->sc_gc_inodes));
>
>         nilfs_put_root(sci->sc_root);
>
>
>
> base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
> --
> This is an AI-generated patch subject to moderation.
> Reply with '#syz upstream' to Sign-off the patch as a human author
> and send it to the upstream kernel mailing lists.
> Reply with '#syz reject' to reject it ('#syz unreject' to undo).
> Reply with '#syz hold' to stop reporting the bug further ('#syz unhold' t=
o undo).
>
> See https://goo.gle/syzbot-ai-patches for information about AI-generated =
patches.
> You can comment on the patch as usual, syzbot will try to address
> the comments and send a new version of the patch if necessary.
> syzbot engineers can be reached at syzkaller@googlegroups.com.
>
> --
> You received this message because you are subscribed to the Google Groups=
 "syzkaller-upstream-moderation" group.
> To unsubscribe from this group and stop receiving emails from it, send an=
 email to syzkaller-upstream-moderation+unsubscribe@googlegroups.com.
> To view this discussion visit https://groups.google.com/d/msgid/syzkaller=
-upstream-moderation/a948dfc0-cade-4b1a-9c23-cda2d0edb75c%40mail.kernel.org=
.
