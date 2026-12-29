Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798536361;
	b=ER3mDc+HthPtc4DezIkPZycSPWLLXOGMJpC1YoubGMHYptpahT/oco2Ws2crbNXxsVTP
	 i84ft9oQT8wZE0q0Qg1KQ/PSFplI33670WXqxqNP0nyuHSGkIAg8VkGdhiLSOWo7aqlK2
	 iHJlOdL9oabx7lM3RCrodzhQ0FK5CloqTBA+Lu9uvDI3XgLab67fmpO8Lv9GRr0fILGtL
	 p+KP55IIAzTUlQEDWvQeD9M/oZC1NFApVCxhnKmV0Br59GAtuU/DfYhxUYmG+L32Yrqbz
	 zyXY1RQBYGeVFkpZYlECBZrAXcEz/LGdxSxLWIl8eGQgOl35IQZguLDQAkGyCZ4wHfQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798536361;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=5ENxuhNYT+7GgLtlLJn5LzqNrsvsiXzeXzFhSQgC4ug=;
	b=yxByD36kGyZQG+Opx4cMLsDEcSjEf6a0sYcIdmkAdi70vJpzDonrQnEMJc66pseSlWj2
	 gNNpnGQIFjVAa8SVhC79FADVzJ3iC9MaqDwqXfySTRVXF8sBMQp3xL9A7z4PBd3y+/xoO
	 yHjm4lkUaB1qeIJSNmloXYeQAz33Km9zkfRjLfhPkaM5CN5A/Lryd+CZQiI3W0R6kT2Ql
	 Fi7winQzQKx6tyoQW0iB8l+d129DF9S2TTGbfx9vEuoh8XwgMHi1ls2GsU+ZXmpJgHYtH
	 UjSWgybK5NqS59rLu8MXTGqcOl3gZpEye9qVER5tnXCfWpSDtyM1qoo5+o4TlRCnyfw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=boE9PkBj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35313606A31F
	for <syzbot@lists.linux.dev>; Tue, 29 Dec 2026 09:26:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35313606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=boE9PkBj
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-6df5e315bd1so7332934eaf.2
        for <syzbot@lists.linux.dev>; Tue, 29 Dec 2026 01:26:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798536360; cv=none;
        d=google.com; s=arc-20260327;
        b=goONqkLocuoOLe/bbs2/6e7tJ1dKihxsu7WLSIiNf5+PSWU9BXWXEZ3NgdMXIGOr7h
         HmlIHhhH8Ao7fuZ8GVckx8ed51GJfp1mIXY+pjh99La+NWaozywei6YayuD6LWeTbkHr
         jYAMRM4lS3vbRggDnbMPJ9hwXM4tWn2pPu1D8OzeDHycqiVmCWYU0USfC6uH4hInMddS
         sLgQENMYXkYuchKZ3atQ05Z5bwe3mCHZStZkZzlhb4Mj5s4Ays5tizmy1wQB89ZRLDcD
         dOafDesckZ+H0YqAZYddRy1OJMafZMl8tqV8t+4xOFw8GjJb4fpP5D+YY1/hpRqDJjqM
         Tbsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5ENxuhNYT+7GgLtlLJn5LzqNrsvsiXzeXzFhSQgC4ug=;
        fh=JKy7XWXm2PmgE7l4jy/o37zoOUnUc1ORInLILq1sRto=;
        b=N7SBM56QPPdt40IjhoYfeqDM0MOAL4zu8jEeWZ0I/3KkENdqYH8IcTPHBaLVVTm2E2
         +1u0PQvrLcpk0e4RBbViEnZMIKsXezgkSZsj51xGQrWAKx22dGosc/nZ+i8tBRQNVRVc
         ait+xb9e3aUXQjvHtTTy2/NjddkAnpH17wrdkjeuQh/O6JmS4wlLPKCS8yd2Mm+rab9O
         mPOhJ5jtRgcnp3nADXQV1X4fkFTwrMtxSOwbG3x5RgP6KieyMzChIfdww5pfahnKFHhb
         L4jgtFne+yb095spxG9Bo1quyBOtWShmfsS9+2CAvqansPlsjbmgwe0jVlMGmnflugr+
         zlxQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798536360; x=1799141160; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5ENxuhNYT+7GgLtlLJn5LzqNrsvsiXzeXzFhSQgC4ug=;
        b=boE9PkBjgK6k91qc/1wgPdyCOXoG98CbiIzEdY0DwLH0qBhAYsPbCkgpz52nd3OIGM
         gz/nwAdkzGuHEpGIODBuMCYtcXKK+U4M0hfg77bdlicMwDNQ84mZZ90l/NDi8hsmPTAW
         5uMXsqhNWoWSHpeyxBhx2v8k2/PA9YTzlgvwAbgVidwuBQeGIpv2PrYT96r5MYyzQNPg
         vknRhbV/Vg6CpgcANT1N9UcVUjZh9OAnOjiJ60qu85a9RdAa0BuHPtoaUtNJL2PyM9/s
         ILW2ciitw783HQuZvauukJ6+nrf2RscrKcfTgBZHZr7ihuBI4+vtMGFTK6Q3oiud8901
         j0lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798536360; x=1799141160;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5ENxuhNYT+7GgLtlLJn5LzqNrsvsiXzeXzFhSQgC4ug=;
        b=O/wi6irUlhTvPZNz7MYifI5VSmBrztOT5cES9a2/oSNeeiEFatgtECeMsWpTY/kXVV
         GmL3danbcYBZMHfqafhU0a9YD57BFiLegI5YjhWgsdshz98L8R5kHzzHik90Hzg1Wbe6
         oSObDKqP5Q6RUUdkNyYCWIFj38wTnPzDA4lGPoZoMDS3/kT9GO55trjhVn5m5D6vHHHq
         hfBkhwWkoVsYrIbUHI8v7IdIo/ewdfzhXrPks7YVGy4qzuzhAJxOfdrEZNaJPEiw3s8q
         hvDuQc7Lt/KUEmVy4MDx2VboHFq7lsIFTybd0XsDKuxarn9oRa6cttkvfmtA5giNLwEM
         VkOQ==
X-Forwarded-Encrypted: i=1; AL+hErEDo8oD+Hb2vFD9COxON8BdBuQxvhYhJ5OwJA1bYVmSZ6GA8/Vn0yVzTBi4hpQWX9TEgfleZ9M=@lists.linux.dev
X-Gm-Message-State: AB4q+uHJpzBKmGJfOBlx6ICv+2goYZKywvSypl/Y19TXE9mlYrD71oqi
	UaWisp5GFT7h2y9omZRITvkVDsdAF483oAqyPVTu6u4Fvo8zw1vRzsUQvN7UiI6sH/AJwPAE2uO
	jHdF4aPMkOhAifIoE6PdX9odb0lOmaadxSeG3gget
X-Gm-Gg: AZFdTZdwcswr/bB5CLgQHpsOJfEdimJz99tyxaZtGnAW31wDrJmFH7XmM5qDO5Ss2jt
	JxQeExVdeJR67L/xOmOyGOdJDIBVvFuY8gzMG+r9QglUtkJh0sp+B6Hkfnl6kxstACRmfGTWBD5
	8AKRYMeAGuYl4N2RNJ4whlxN0DFzZ9Se5pK/ZUQ9lljzJ8jWl28nBOfVKcdtVAQSDbXiJzHTyOf
	k+WDNH86z6OfYnfrDdCi73GGNzoQQyAoVszUODLuKinQfC2pSmMYOGXtWERqIqh5QJFnw4qeyaS
	/JjpYhNwfNdx4c/YZASKHWBG3aOdn61ctmaJI/Fa/S+E4ORKNoQELT20NQf5fHk9gj472dW7HNn
	95uGJJ5rpOj8MG3rmFO+3av+QvRtcMg0AgNHe4gXCTus7GsujlbYofWZyUJOdFV8HiTREYiw0Rz
	JJL/RwWcPkZVKT8h/UTLr/+93oZFreHm2cQAV5kwHFW0UM5jcsr2q1Bh17JGhoaiJyVDylwQ==
X-Received: by 2002:a05:6820:4b83:b0:6f4:9618:bada with SMTP id
 006d021491bc7-73ab49898b6mr17770500eaf.0.1798536359552; Tue, 29 Dec 2026
 01:25:59 -0800 (PST)
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <88f40db6-741f-433c-8e32-8c866718d777@mail.kernel.org>
In-Reply-To: <88f40db6-741f-433c-8e32-8c866718d777@mail.kernel.org>
From: Aleksandr Nogikh <nogikh@google.com>
Date: Tue, 29 Dec 2026 10:25:47 +0100
X-Gm-Features: Aa3M54qA7PKZOwmrfqtwGOZmg6j74zjVQWF3u8CjYccrEQCoVXbRIikwpWbefEs
Message-ID: <CANp29Y6uCTYXeZsEq1DWBDxy8ZfiCOKDKD94XQKfnLk1306-Jg@mail.gmail.com>
Subject: Re: [PATCH RFC] dm thin metadata: zero-initialize dm_pool_metadata on allocation
To: syzbot <syzbot@kernel.org>
Cc: syzkaller-upstream-moderation@googlegroups.com, syzbot@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

#syz hold

On Mon, Dec 28, 2026 at 6:33=E2=80=AFPM 'syzbot' via
syzkaller-upstream-moderation
<syzkaller-upstream-moderation@googlegroups.com> wrote:
>
> dm_pool_metadata_open() allocates struct dm_pool_metadata with
> kmalloc_obj(*pmd) and does not initialize its embedded data_space_map_roo=
t
> and metadata_space_map_root staging buffers (each SPACE_MAP_ROOT_SIZE, or
> 128 bytes). save_sm_roots() populates these buffers using dm_sm_root_size=
()
> and dm_sm_copy_root(), which for both space map implementations only writ=
e
> sizeof(struct disk_sm_root) (32 bytes), leaving the trailing 96 bytes of
> each buffer uninitialized. copy_sm_roots() then copies the full 128 bytes
> of both buffers into struct thin_disk_superblock in both
> __write_initial_superblock() and __commit_transaction(), leaking 192 byte=
s
> of uninitialized slab memory to block 0 of the metadata device. When sect=
or
> 0 is later read back during partition scanning, valid_ptec_sector()
> checksums those bytes and triggers a KMSAN uninit-value report in
> adfspart_check_POWERTEC().
>
> Use kzalloc_obj(*pmd) instead of kmalloc_obj(*pmd) in
> dm_pool_metadata_open() so struct dm_pool_metadata and the unused trailin=
g
> bytes of both space map root buffers are zero-initialized on allocation.
> This prevents uninitialized kernel memory from being written to the
> metadata device and matches dm-cache-metadata.c, dm-clone-metadata.c, and
> dm-era-target.c, which already zero-allocate their metadata structs with
> kzalloc_obj().
>
> Fixes: 5a32083d03fb ("dm: take care to copy the space map roots before
> locking the superblock")
> Cc: stable@vger.kernel.org
>
> Fixes: 5a32083d03fb ("dm: take care to copy the space map roots before lo=
cking the superblock")
> Assisted-by: Gemini:gemini-helium Gemini:gemini-4-carbon syzbot
> Reported-by: syzbot+edd08eeaddccb89712ee@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3Dedd08eeaddccb89712ee
> Link: https://syzkaller.appspot.com/ai_job?id=3Dc8a98a1f-fe75-49a3-84a6-5=
40a28093a97
> To: "Alasdair Kergon" <agk@redhat.com>
> To: "Benjamin Marzinski" <bmarzins@redhat.com>
> To: <dm-devel@lists.linux.dev>
> To: "Mikulas Patocka" <mpatocka@redhat.com>
> To: "Mike Snitzer" <snitzer@kernel.org>
> To: "Joe Thornber" <ejt@redhat.com>
>
> ---
> diff --git a/drivers/md/dm-thin-metadata.c b/drivers/md/dm-thin-metadata.=
c
> index 03df0b1aa..2bd8b3d03 100644
> --- a/drivers/md/dm-thin-metadata.c
> +++ b/drivers/md/dm-thin-metadata.c
> @@ -961,7 +961,7 @@ struct dm_pool_metadata *dm_pool_metadata_open(struct=
 block_device *bdev,
>         int r;
>         struct dm_pool_metadata *pmd;
>
> -       pmd =3D kmalloc_obj(*pmd);
> +       pmd =3D kzalloc_obj(*pmd);
>         if (!pmd) {
>                 DMERR("could not allocate metadata struct");
>                 return ERR_PTR(-ENOMEM);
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
-upstream-moderation/88f40db6-741f-433c-8e32-8c866718d777%40mail.kernel.org=
.
