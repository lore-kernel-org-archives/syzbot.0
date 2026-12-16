Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797460125;
	b=ACwfwPp9ZzdpQm8lnh1Zs3H6p6UGJakSiOhXv/87wQonxfjeuIaC2XbKUjmVUDt0a3Lq
	 d4FcuEK69riWx5MdFDYZhnAiuY5YQb4ev7vJe6GHA+rPXQdmzqYbbs+uvteN1sRZyCzKT
	 4aeyLGS8oW8Ghd5y5TaO0/lbE7lxjTmS9KG6e9EmaKK2aaw7hqVrEU3kJw9WgDvP9b/gj
	 OqcTTdmoPWfxXuCk2kvXJm6c/Oig+qdWjfd4ALRIc10UGcC1qR/Bn47ScVrFz3BklAbMv
	 s+/bGgmKwLScYkMrMU/F9JWfDZw2kYek3ysklIoNpB1OkcgjTY2zILVyvP7+ucAIEhA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460125;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=fJkpQJApAVQaBRt0xdIQiHH2Z1KOqmMWilpFp7EmhVs=;
	b=o7qGvGvcvu/ONpgWVnkXY6/QPE5Twk77143/jtCx9R45v1ZoXEKIVEJT+4HW27IKAISv
	 yGPOhZFdj5gKgHCYlv02h/UEYT5eW+5n9Vmp/i6s9qjRFfk6LvsJiRdzShkyOhGPHBrjs
	 z9emKziZObKW3r+9CNEsyYULYtE96fNs/niUGikN5fLx+JUfN/H314p39g326v/0n8Mqq
	 TvV7Xe6J2rQ/6wQFuiubhCuRiNqBikeWDV0ycSaiVOJ1orno7cBwfUqQlnkdPLOGrILEV
	 MSoSiwbgrvudoSFXw96A3QsZ7eCG4P/IrOOUanv87nMZCSH1TNDTRMhZ4urGKgIu+jw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kICt9wtH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23C53606A31D
	for <syzbot@lists.linux.dev>; Wed, 16 Dec 2026 22:28:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23C53606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kICt9wtH
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-71dfc4d5104so96756eaf.1
        for <syzbot@lists.linux.dev>; Wed, 16 Dec 2026 14:28:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797460124; cv=none;
        d=google.com; s=arc-20260327;
        b=qkgDRK9Z7NltAs9kfYFbnxKJu+2gK0tICHOt9fA28wmgBNDvg4rVei1vaN1UOAhOa3
         UyoO/DPjgAyoKYjKuM55Ogvako8YVVK/Q8Gh68fmG3YOH/XtnolCW3tUt30faciSiO+d
         yNceWkOS+hbzJInXJDB+9fMFGSiUXemf+UO8irS51GDHUQjBDs+wfLE30SP+TxFjXtA7
         lYOxXM79COvI50FLP6TlJycE9O/Eq7KYi1Lw2CSmio0oO26LFQX5YeXTufWO2OOW+Ov6
         wBU8LZn0H0eq/tbkSMaf6gl+jQU7ytior3JI2CocZkT2VxP0MT4kqyRhR7RPbS3QD/wO
         s0hA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fJkpQJApAVQaBRt0xdIQiHH2Z1KOqmMWilpFp7EmhVs=;
        fh=to1W+tfmxXUihjcrYnXe83abTkOrt1byeMMvBRQOn1o=;
        b=XCEhXP0nrUvUnpRfLHAFLgngAJm+HAYabjrvtOip5q0d3cSyx/zFF8VG/9fGr5nkO3
         T/RHoHyDxer9GCzPIQp5hVQIthkTD1Ye2WqZXKa5raP9F6f3F5MUpbGOrHHiWjl9j224
         nVgW/etZbSItlGI26cP5nMDNi+Ddn10TB/UevlwnqvugFm8nfEpvT6wrHrkwhmNnEc3b
         PpaCXnJQlgCcOdh7ICLz5K21Y6/ea0lMiH93V4Xk19dLk5WLLAEzBNV5GVTjH08Ei9c9
         tdolnvlM4tL3+g99RuEZHA4mmsDwbVZz9ZjXO91DQ3KTJbW0KnMRSVO0avss7t8EdbJA
         LTnw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797460124; x=1798064924; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fJkpQJApAVQaBRt0xdIQiHH2Z1KOqmMWilpFp7EmhVs=;
        b=kICt9wtH46UXjNxqnD+LmrVODM6MsqPjv7Y3JXiODCjMnxG97G//GnJyTu5suzF+FN
         UZ10yPuY2bY5CWyI3HH0sysEZL1Wr0/D7CXRd0ZxrdRhzYGfh+LtW5GrgQsmWqoyPqI/
         U/gp3Cy36eIVLUnRz/H1uEBmxoCfdxFvTTwZwU9xwhT2Wy9+MB8uNaLl74DUWx2ucAjS
         HwXi+tkEIoAjjS/a3vuoKb5/bkXok9lke8vl5I8YwD+pMqLTlbYt6rduRZgwilBXKn8N
         bpiXFxUFVF76kO5NEX0C+GIq40pKpasCZf92cbgGLOoQCxlt06Ika6eqKEsAaEXNWWKs
         SUPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797460124; x=1798064924;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fJkpQJApAVQaBRt0xdIQiHH2Z1KOqmMWilpFp7EmhVs=;
        b=T0Dw8KuGp62RCOPbFUTgyEHAYKhqSDSxaKfJuwJBQPuaKXt6guggIOQ809lK1uR0gM
         GZTTtaxmlHsTyZzOtTEtu72JNzxicI6aiF5F7ZM4YZzw/OZQSSCKxV3t7RM7E2OhjHqB
         7yv/sWJhUaV2H/g6EAaYFyLSbyz+UbVSyorZJPjqwTOI4Escj9vSZAdFbgYSiNKBUh6I
         KC+m03Z/Q9AG3vQu0wyFe/YOdxeamvh2PQofjZpZiYYXlhp2yn30D1WoyQyfAUbiriHj
         l6H+yfmedF8AnXYRQjsyltlOn0113V5lxqOhEZ7OD4m357kZVobGG//Y8i4NrKZ0GfV9
         DcIQ==
X-Forwarded-Encrypted: i=1; AL+hErFRJG8G7dpGY4zHEecwPa5BQvgT1Q5rSTJlD5ppw042Xs6SHLhVL/BItKguRWVGJRC9p3x5cuk=@lists.linux.dev
X-Gm-Message-State: AB4q+uFDpJY+efc6GFJBLPqTuKJX54VK+rmTFccQ4piuv3wXYhqj8rDZ
	+YkjT6KRrnXjjDzKVowUtnecORuTmlwbGfqCFnAq1SK3XKlXiDBcnoMIgvJfzzRpdlTMV68IrDP
	uDDhPoGhd3W0CF80We8Or36o6Az3qhit0JmJlwY8CAhNdLngT8pq+BgBS
X-Gm-Gg: AZFdTZcSZ2wISKyDrEK/gA2L7p0CCFmhlWWlVFyoEeOP37D2Q1iWaBozK9xXRCPdGYC
	7mw6YmAktopP6pOZEW7yjCoX+uH/MRZ+7uWWSz7tkCcoR4rOH6qlvzXd7LJnLgJdHWZOF8LbDl7
	EJyC4Ae4N4n5R0n0uW/UjKwSUO0gEifFqJzGppYoKrbQnpyPwL0kHO48P9pY4hMAHEBO5rCj87T
	mubEX6HPkpmHG5/grmcOlwoPReBOisggcBoGY+mebgYN/OY7IrSNxwRRQnWNrWJ9NicrZgdbsCf
	Kfz88LGjd4XGNI7mDvqMWyqNHz5ARqDIskP9n+bRFDyiSQSHYxtGSjg7nPc1pmbTtshrHPcs7/f
	iamWBao8e84H83HSehqlb4S1uwvKsImBGhvkFuby2X/RwjChX94LxyzGwTIuHhe+LvWK4EJXEiT
	uA0MRTeCc7x+H01uR0n2s4jEfcjNniZ4duJ4yIS8nRUh7yRYoWTv2uQSRv0fef8VvtHOpN/84Cu
	qpxbQHncXvY9PUU+nGG1RYByQDDghJDgPsg4Ne1mpucCDbbuDM=
X-Received: by 2002:a05:6820:198c:b0:6dd:ddb6:b242 with SMTP id
 006d021491bc7-71ff7322f28mr2807607eaf.72.1797460123501; Wed, 16 Dec 2026
 14:28:43 -0800 (PST)
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <68b311bf-3ee8-468c-948b-8afecfe64768@mail.kernel.org>
In-Reply-To: <68b311bf-3ee8-468c-948b-8afecfe64768@mail.kernel.org>
From: Aleksandr Nogikh <nogikh@google.com>
Date: Wed, 16 Dec 2026 23:28:30 +0100
X-Gm-Features: Aa3M54o5M9MJ_FXiTuC7pOwLOmmujSTr5MDWXlT0ab9U3E3kzxJiKcCaW-OH4SU
Message-ID: <CANp29Y5PN36Ry2aPiPNJje6-vVnYrgoLR1-xKxYWX112cVTH4w@mail.gmail.com>
Subject: Re: [PATCH RFC] dm: reject empty request-based tables on bio-based devices
To: syzbot <syzbot@kernel.org>
Cc: syzkaller-upstream-moderation@googlegroups.com, syzbot@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

#syz hold

On Wed, Dec 16, 2026 at 7:59=E2=80=AFPM 'syzbot' via
syzkaller-upstream-moderation
<syzkaller-upstream-moderation@googlegroups.com> wrote:
>
> In dm_table_determine_type(), the request-based verification path
> overwrites t->type with the live table's type when the new table's device
> list is empty. If a bio-based mapped_device is active and userspace loads
> an empty request-based table such as a multipath target with zero priorit=
y
> groups, t->type is overwritten from DM_TYPE_REQUEST_BASED to
> DM_TYPE_BIO_BASED (or DM_TYPE_DAX_BIO_BASED). This bypasses the
> is_valid_type() check in table_load() and binds a request-based target on=
to
> a bio-based device whose md->queue->requeue_work was never initialized an=
d
> whose bio mempools lack struct dm_bio_details padding. Subsequent suspend
> or path-failure handling calls dm_mq_kick_requeue_list(), triggering
> debugobjects and workqueue warnings on the uninitialized requeue_work (su=
ch
> as "ODEBUG: assert_init not available" and warnings in
> __queue_delayed_work() and __queue_work()). In addition, multipath_ctr()
> arms m->nopath_timer via enable_nopath_timeout() before table_load()
> validates the table type or initializes the device queue, allowing
> queue_if_no_path_timeout_work() to run on an unvalidated or rejected tabl=
e
> when queue_if_no_path_timeout_secs is non-zero.
>
> Remove the live_table type inheritance from the request-based path in
> dm_table_determine_type() while keeping the early return when the device
> list is empty, since DM_TYPE_REQUEST_BASED is the only request-based mode
> and preserving it ensures table_load() rejects incompatible bio-based
> devices while still allowing valid empty request-based tables. Also move
> the initial enable_nopath_timeout() call from multipath_ctr() to
> multipath_resume(), guarded by !timer_pending(&m->nopath_timer) under
> m->lock, so the timeout timer is only armed once the table has been
> validated and activated and existing timer progress is preserved across
> suspend and resume cycles.
>
> Fixes: 6936c12cf809 ("dm table: fix 'all_blk_mq' inconsistency when an em=
pty table is loaded")
> Assisted-by: Gemini:gemini-4-hydrogen Gemini:gemini-4-carbon Gemini:gemin=
i-3.8-flash syzbot
> Reported-by: syzbot+f6d204856e6c74e2d2e6@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3Df6d204856e6c74e2d2e6
> Link: https://syzkaller.appspot.com/ai_job?id=3Db3bc5962-a8f3-4ff0-9b30-9=
14550b98722
> To: "Alasdair Kergon" <agk@redhat.com>
> To: "Benjamin Marzinski" <bmarzins@redhat.com>
> To: <dm-devel@lists.linux.dev>
> To: "Mikulas Patocka" <mpatocka@redhat.com>
> To: "Mike Snitzer" <snitzer@kernel.org>
> To: "Mike Snitzer" <snitzer@redhat.com>
>
> ---
> diff --git a/drivers/md/dm-mpath.c b/drivers/md/dm-mpath.c
> index d2e94b96d..4113e2072 100644
> --- a/drivers/md/dm-mpath.c
> +++ b/drivers/md/dm-mpath.c
> @@ -1259,10 +1259,6 @@ static int multipath_ctr(struct dm_target *ti, uns=
igned int argc, char **argv)
>                 goto bad;
>         }
>
> -       spin_lock_irq(&m->lock);
> -       enable_nopath_timeout(m);
> -       spin_unlock_irq(&m->lock);
> -
>         ti->num_flush_bios =3D 1;
>         ti->num_discard_bios =3D 1;
>         ti->num_write_zeroes_bios =3D 1;
> @@ -1773,6 +1769,8 @@ static void multipath_resume(struct dm_target *ti)
>                 set_bit(MPATHF_QUEUE_IF_NO_PATH, &m->flags);
>                 clear_bit(MPATHF_SAVED_QUEUE_IF_NO_PATH, &m->flags);
>         }
> +       if (!timer_pending(&m->nopath_timer))
> +               enable_nopath_timeout(m);
>
>         DMDEBUG("%s: %s finished; QIFNP =3D %d; SQIFNP =3D %d",
>                 dm_table_device_name(m->ti->table), __func__,
> diff --git a/drivers/md/dm-table.c b/drivers/md/dm-table.c
> index 48f25ab6b..a95a0ecc0 100644
> --- a/drivers/md/dm-table.c
> +++ b/drivers/md/dm-table.c
> @@ -983,16 +983,8 @@ static int dm_table_determine_type(struct dm_table *=
t)
>                 return -EINVAL;
>         }
>
> -       if (list_empty(devices)) {
> -               int srcu_idx;
> -               struct dm_table *live_table =3D dm_get_live_table(t->md, =
&srcu_idx);
> -
> -               /* inherit live table's type */
> -               if (live_table)
> -                       t->type =3D live_table->type;
> -               dm_put_live_table(t->md, srcu_idx);
> +       if (list_empty(devices))
>                 return 0;
> -       }
>
>         ti =3D dm_table_get_immutable_target(t);
>         if (!ti) {
>
>
> base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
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
-upstream-moderation/68b311bf-3ee8-468c-948b-8afecfe64768%40mail.kernel.org=
.
